From: "hallettj" <hallettj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Mon, 25 Mar 2024 01:11:48 +0000
Message-ID: <289664.c2017039636@nixpkgs.nixlore.dev>
In-Reply-To: <289664@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#issuecomment-2017039636
X-GitHub-Login: hallettj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that `pnpm-lock-export` hasn't been updated in quite a while. I dusted it off, updated it for the latest `pnpm-lock.yaml` format, and got it into good shape for converting gitbutler's lock file to a `yarn.lock`. (I didn't do much to update conversions to `package-lock.json` - that might need some more work.)

I updated my PR off of this PR, https://github.com/hacker1024/nixpkgs/pull/2, to use the converted lock file.

My `pnpm-lock-export` branch is here: https://github.com/hallettj/pnpm-lock-export
