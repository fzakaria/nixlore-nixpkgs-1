From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: add darwin-aliases.nix
Date: Wed, 27 Mar 2024 06:56:20 +0000
Message-ID: <299360.r1962454147@nixpkgs.nixlore.dev>
In-Reply-To: <299360@nixpkgs.nixlore.dev>
References: <299360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299360#pullrequestreview-1962454147
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

testing:
- added alias with a throw and it threw
- added alias to another package and got other package
- ran [meta checks locally](https://github.com/NixOS/ofborg?tab=readme-ov-file#running-meta-checks-locally) and validated that the aliases were not used.

Reviewed-by: ghost <ghost@users.noreply.github.com>
