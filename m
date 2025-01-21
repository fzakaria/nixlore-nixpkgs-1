From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: drop findutils locate support
Date: Tue, 21 Jan 2025 16:16:35 +0000
Message-ID: <375544.r2565060450@nixpkgs.nixlore.dev>
In-Reply-To: <375544@nixpkgs.nixlore.dev>
References: <375544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375544#pullrequestreview-2565060450
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks generally good to me. Cherry-picking it and testing it with unstable works fine.

I would suggest switching to `plocate` as the default package, if there arent any specific reasons to prefer 'mlocate'. 
It seems close to `mlocate` feature wise, but appears to be the fastest implementation and the one generally recommended nowadays.
