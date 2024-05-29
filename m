From: "PigeonF" <PigeonF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushell: 0.93.0 -> 0.94.0
Date: Wed, 29 May 2024 16:24:09 +0000
Message-ID: <315618.c2137811338@nixpkgs.nixlore.dev>
In-Reply-To: <315618@nixpkgs.nixlore.dev>
References: <315618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315618#issuecomment-2137811338
X-GitHub-Login: PigeonF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nushellFull` package [attempts to build the `dataframe` feature](https://github.com/getchoo/nixpkgs/blob/9a326e227e49c269e60c894449afb728c114754b/pkgs/top-level/all-packages.nix#L27496), which [has been removed in this nushell release](https://www.nushell.sh/blog/2024-05-28-nushell_0_94_0.html#breaking-changes-toc).
