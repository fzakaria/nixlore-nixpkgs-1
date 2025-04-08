From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eval check not catching certain eval errors
Date: Tue, 08 Apr 2025 18:30:15 +0000
Message-ID: <397184.c2787338172@nixpkgs.nixlore.dev>
In-Reply-To: <397184@nixpkgs.nixlore.dev>
References: <397184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397184#issuecomment-2787338172
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some other observations:

1. I'm not actually getting any attrpaths or outpaths from `nix-env`, but maybe that's because I'm not testing this on aarch64-linux? *shrug*
2. OfBorg seemingly didn't catch this issue either, which is... definitely bizarre to me.
