From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tytools: 0.9.8 -> 0.9.9
Date: Fri, 07 Mar 2025 06:24:24 +0000
Message-ID: <385393.c2705633074@nixpkgs.nixlore.dev>
In-Reply-To: <385393@nixpkgs.nixlore.dev>
References: <385393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385393#issuecomment-2705633074
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source hash is not reproducible on darwin.  We can see it [here in CI](https://github.com/NixOS/nixpkgs/runs/38253713761), and now it's causing [issues on Hydra](https://hydra.nixos.org/build/291882611) even for linux builds (lottery which platform attempts to download the source first).
