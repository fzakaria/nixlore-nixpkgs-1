From: "Marin-Kitagawa" <Marin-Kitagawa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Notesnook v3.0.8 -> v3.0.13
Date: Sun, 28 Jul 2024 04:00:20 +0000
Message-ID: <330464.rc1694055217@nixpkgs.nixlore.dev>
In-Reply-To: <330464.rc1693997659@nixpkgs.nixlore.dev>
References: <330464@nixpkgs.nixlore.dev> <330464.rc1693997659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330464#discussion_r1694055217
X-GitHub-Login: Marin-Kitagawa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/notesnook/default.nix b/pkgs/applications/misc/notesnook/default.nix
> @@ -1,12 +1,17 @@
> [...]
>    inherit (stdenv.hostPlatform) system;
>    throwSystem = throw "Unsupported system: ${system}";
>  
> +  pname = "notesnook";
> +  version = {
> +    x86_64-linux = "3.0.13";
> +    x86_64-darwin = "3.0.8";
> +    aarch64-darwin = "3.0.8";

Done
