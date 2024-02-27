From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glibc: 2.38-44 -> 2.39-5
Date: Tue, 27 Feb 2024 22:40:02 +0000
Message-ID: <287594.c1967798328@nixpkgs.nixlore.dev>
In-Reply-To: <287594@nixpkgs.nixlore.dev>
References: <287594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287594#issuecomment-1967798328
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the only regression I found is https://hydra.nixos.org/build/249763145 (_389ds-base). See also https://github.com/389ds/389-ds-base/issues/5962. However, the package is pretty outdated (not even the latest patch-level for the minor we have) and the patch doesn't apply, so I'll just mark it as broken and leave it to the maintainer.

Haven't seen anything else. I only built aarch64-linux's stdenv so far, nothing more. So perhaps we want to do one Hydra eval of aarch64-linux as well?
