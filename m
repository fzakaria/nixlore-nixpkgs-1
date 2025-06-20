From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases: warnOnInstantiate all aliases if `config.warnAliases=true`
Date: Fri, 20 Jun 2025 06:05:41 +0000
Message-ID: <414658.r2944659920@nixpkgs.nixlore.dev>
In-Reply-To: <414658@nixpkgs.nixlore.dev>
References: <414658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414658#pullrequestreview-2944659920
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Neat change.
I see two open questions:
- `lib` of `pkgs` should be strictly equal to just importing `lib` otherwise that could open the box of pandora. cc @roberth @infinisil 
- Should there be a more granular decision for `warnAliases` ?
