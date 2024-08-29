From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bleep: init at 0.0.7
Date: Thu, 29 Aug 2024 02:49:08 +0000
Message-ID: <321599.rc1735499819@nixpkgs.nixlore.dev>
In-Reply-To: <321599.patch.0aded5b759aa@nixpkgs.nixlore.dev>
References: <321599@nixpkgs.nixlore.dev> <321599.patch.0aded5b759aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321599#discussion_r1735499819
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleep/package.nix b/pkgs/by-name/bl/bleep/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    license = licenses.mit;
> +    description = "Bleeping fast scala build tool";
> +    mainProgram = "bleep";
> +    platforms = [
> +      "x86_64-linux"
> +      "x86_64-apple-darwin"
> +      "arm64-apple-darwin"
> +    ];

These platform strings look wrong for darwin.
