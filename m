From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyspersecond: init at 8.9
Date: Fri, 08 Mar 2024 22:43:50 +0000
Message-ID: <281495.c1986527084@nixpkgs.nixlore.dev>
In-Reply-To: <281495@nixpkgs.nixlore.dev>
References: <281495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281495#issuecomment-1986527084
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a big restructuring of the whole derivation, hopefully this way its in a more "override"-able state.

I also dropped the usage of `canonicalize-jars-jook` in place of a better built-in solution (added by a patch file)
