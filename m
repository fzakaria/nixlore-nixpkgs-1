From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lightningcss:_1.29.0_=E2=86=92_1.29.2?=
Date: Thu, 06 Mar 2025 12:46:54 +0000
Message-ID: <387573.rc1983294368@nixpkgs.nixlore.dev>
In-Reply-To: <387573.patch.3091ec121eda@nixpkgs.nixlore.dev>
References: <387573@nixpkgs.nixlore.dev> <387573.patch.3091ec121eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387573#discussion_r1983294368
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightningcss/package.nix b/pkgs/by-name/li/lightningcss/package.nix
> @@ -8,17 +8,17 @@
>  
>  rustPlatform.buildRustPackage rec {

hi, could you change this to finalAttrs? Rust builders have support now.
