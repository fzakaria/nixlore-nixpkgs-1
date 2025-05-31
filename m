From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexttrace: fix darwin build by adding -checklinkname=0 flag
Date: Sat, 31 May 2025 04:32:39 +0000
Message-ID: <402975.rc2117235851@nixpkgs.nixlore.dev>
In-Reply-To: <402975.patch.e78b19d73a2d@nixpkgs.nixlore.dev>
References: <402975@nixpkgs.nixlore.dev> <402975.patch.e78b19d73a2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402975#discussion_r2117235851
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexttrace/package.nix b/pkgs/by-name/ne/nexttrace/package.nix
> @@ -23,6 +23,7 @@ buildGoModule rec {
>      "-s"
>      "-w"
>      "-X github.com/nxtrace/NTrace-core/config.Version=v${version}"

Better to attach a comment that refers to https://github.com/nxtrace/NTrace-core/issues/247
