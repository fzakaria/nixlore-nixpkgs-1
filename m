From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-manta: 5.4.1 -> 5.4.2
Date: Mon, 22 Jan 2024 11:28:29 +0000
Message-ID: <282868.rc1461726937@nixpkgs.nixlore.dev>
In-Reply-To: <282868.rc1461716062@nixpkgs.nixlore.dev>
References: <282868@nixpkgs.nixlore.dev> <282868.rc1461716062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282868#discussion_r1461726937
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/manta/default.nix b/pkgs/tools/admin/manta/default.nix
> @@ -50,6 +50,7 @@ buildNpmPackage rec {
>    meta = with lib; {
>      description = "Manta Object-Storage Client CLIs and Node.js SDK";
>      homepage = "https://github.com/TritonDataCenter/node-manta";
> +    changelog = "https://github.com/TritonDataCenter/node-manta/blob/master/CHANGES.md";

Thanks, good point. Fixed.
