From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mistral-rs: fix cuda support
Date: Wed, 02 Apr 2025 10:49:57 +0000
Message-ID: <343254.rc2024580010@nixpkgs.nixlore.dev>
In-Reply-To: <343254.patch.0c507df09065@nixpkgs.nixlore.dev>
References: <343254@nixpkgs.nixlore.dev> <343254.patch.0c507df09065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343254#discussion_r2024580010
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix

Looks like it's not in the release file: https://hydra.nix-community.org/job/nixpkgs/cuda/mistral-rs.x86_64-linux
