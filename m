From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angular-language-server: init at 18.2.0
Date: Tue, 22 Oct 2024 06:21:41 +0000
Message-ID: <350257.c2428355702@nixpkgs.nixlore.dev>
In-Reply-To: <350257@nixpkgs.nixlore.dev>
References: <350257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350257#issuecomment-2428355702
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We are not arch Linux, please drop the bin suffix.

I have put this because there are already some packages with the -bin suffix in nixpkgs, e.g. vlc-bin, vault-bin and all the prebuilt jdks-bins. Do we have another naming convention to differentiate binary builds from source builds for the same package?
