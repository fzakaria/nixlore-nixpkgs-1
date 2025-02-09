From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{bpycv,zcs,boxx,fn}: remove
Date: Sun, 09 Feb 2025 17:16:19 +0000
Message-ID: <380443.c2646421747@nixpkgs.nixlore.dev>
In-Reply-To: <380443@nixpkgs.nixlore.dev>
References: <380443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380443#issuecomment-2646421747
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We, at $WORK, initially used this bpycv for a internal project. Nix helped us deal with patching a object leakage bug which has [been upstreamed](https://github.com/DIYer22/bpycv/pull/40) and this nix nature of requiring one to specify everything then become more of a hassle than a advantage, so we moved to Conda.
