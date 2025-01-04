From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatsu: 0.3.0 -> 0.3.2
Date: Sat, 04 Jan 2025 14:13:08 +0000
Message-ID: <370567.rc1903105888@nixpkgs.nixlore.dev>
In-Reply-To: <370567.patch.9bf1108bad5b@nixpkgs.nixlore.dev>
References: <370567@nixpkgs.nixlore.dev> <370567.patch.9bf1108bad5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370567#discussion_r1903105888
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatsu/package.nix b/pkgs/by-name/ha/hatsu/package.nix
> @@ -1,26 +1,28 @@
>  {
>    fetchFromGitHub,

Inputs should be listed in the order of apparition in the derivation.
Except for `lib` which should always be at the very top.
