From: "Marin-Kitagawa" <Marin-Kitagawa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Notesnook v3.0.8 -> v3.0.13
Date: Sat, 27 Jul 2024 18:50:27 +0000
Message-ID: <330464.rc1694003416@nixpkgs.nixlore.dev>
In-Reply-To: <330464.rc1693997659@nixpkgs.nixlore.dev>
References: <330464@nixpkgs.nixlore.dev> <330464.rc1693997659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330464#discussion_r1694003416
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

Hey @xzfc,
I actually don't own a Mac or ARM-based Linux system. So, I couldn't test them. I am new to NixOS and I don't know any other way to test them without actual MacBook or ARM-based Linux system
