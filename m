From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtraceevent: 1.8.2 -> 1.8.3
Date: Sun, 01 Sep 2024 11:35:10 +0000
Message-ID: <329910.c2323300387@nixpkgs.nixlore.dev>
In-Reply-To: <329910@nixpkgs.nixlore.dev>
References: <329910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329910#issuecomment-2323300387
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated nixpkgs-review posted above. Failing old versions of `perf` are broken even without this PR. See:
- https://hydra.nixos.org/build/270110886
- https://hydra.nixos.org/build/269581093
- https://hydra.nixos.org/build/270104944
- https://hydra.nixos.org/build/270099266
- ...
