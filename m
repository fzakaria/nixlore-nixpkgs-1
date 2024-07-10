From: "bonsairobo" <bonsairobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `wemux` package is missing `wemux.conf`
Date: Wed, 10 Jul 2024 10:03:05 +0000
Message-ID: <326056.c2220077508@nixpkgs.nixlore.dev>
In-Reply-To: <326056@nixpkgs.nixlore.dev>
References: <326056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326056#issuecomment-2220077508
X-GitHub-Login: bonsairobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest looking at the diff caused by the string substitutions. Many of them are unexpected.
