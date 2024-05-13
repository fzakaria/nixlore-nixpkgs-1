From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: reduce closure size when using extra components
Date: Mon, 13 May 2024 10:07:55 +0000
Message-ID: <297933.c2107167955@nixpkgs.nixlore.dev>
In-Reply-To: <297933@nixpkgs.nixlore.dev>
References: <297933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297933#issuecomment-2107167955
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So seems there is a concept of hidden components in `google-cloud-sdk` which is to prevent such components from being listed and advertised for various reasons.

I have now updated the script to check for the `snapshot.json` files to verify plugin is installed and also checking the component list output for components that are not marked as hidden.

This got a passing build for the command including all the Linux supported components.
