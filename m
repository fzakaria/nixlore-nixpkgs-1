From: "Arbel-arad" <Arbel-arad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rockpass: init at 0.12.0
Date: Sat, 15 Mar 2025 12:00:12 +0000
Message-ID: <390088.rc1996803148@nixpkgs.nixlore.dev>
In-Reply-To: <390088.rc1996793683@nixpkgs.nixlore.dev>
References: <390088@nixpkgs.nixlore.dev> <390088.rc1996793683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390088#discussion_r1996803148
X-GitHub-Login: Arbel-arad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rockpass/package.nix b/pkgs/by-name/ro/rockpass/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildInputs = [
> +    sqlite
> +  ];
> +
> +  meta = {
> +    description = "A small and ultrasecure LessPass database API server written in Rust";
> +    homepage = "https://gitlab.com/ogarcia/rockpass";
> +    license = lib.licenses.gpl3;

on the project page it says "or later", should i file an issue on upstream?



![image](https://github.com/user-attachments/assets/8a835967-a4e2-4ed7-a793-5631ee061cb6)
