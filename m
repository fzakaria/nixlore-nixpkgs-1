From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Run0
Date: Tue, 08 Jul 2025 22:33:06 +0000
Message-ID: <423642.c3050463071@nixpkgs.nixlore.dev>
In-Reply-To: <423642@nixpkgs.nixlore.dev>
References: <423642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423642#issuecomment-3050463071
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the "exec -a" part is subject to change, its the quickest way i could get it working. Permanent solution would be to make a dummy derivation that simply recreates the symlink in its own $out, or modifying `wrapper.c` to enable argv[0] override by maintainer.
