From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.cpptools: aarch64 support
Date: Thu, 11 Jan 2024 01:08:11 +0000
Message-ID: <273416.rc1448167623@nixpkgs.nixlore.dev>
In-Reply-To: <273416.rc1421889805@nixpkgs.nixlore.dev>
References: <273416@nixpkgs.nixlore.dev> <273416.rc1421889805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273416#discussion_r1448167623
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
> @@ -30,14 +30,20 @@
>  
>  let
>    gdbDefaultsTo = if gdbUseFixed then "${gdb}/bin/gdb" else "gdb";
> +  base = if stdenv.hostPlatform.system == "x86_64-linux" then {

@StarGate01 This is fixed now
