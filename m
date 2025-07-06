From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanche-cli: init at 1.9.2
Date: Sun, 06 Jul 2025 13:29:57 +0000
Message-ID: <420680.c3041525050@nixpkgs.nixlore.dev>
In-Reply-To: <420680@nixpkgs.nixlore.dev>
References: <420680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420680#issuecomment-3041525050
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. using emulator to install shell completions and/or manpages is not advised any more, [Tracking: generating completion/manual by running compiled program breaks cross compilation #308283 (comment)](https://github.com/NixOS/nixpkgs/issues/308283#issuecomment-2443991607)
>    To test this build `nix build -f . pkgsCross.aarch64-multiplatform.avalanche-cli --arg config '{allowUnfree = true;}'`
> 2. and `-s` to strip the output binary.
> 3. and I created a wrapper which disables update checks entirely for the end user. Feel free to ignore this part if you think otherwise.

I like it, thanks for the feedback.

Done!
