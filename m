From: "CryoMyst" <CryoMyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elf-info: init at 0.3.0
Date: Tue, 05 Mar 2024 16:52:05 +0000
Message-ID: <291322.rc1513169155@nixpkgs.nixlore.dev>
In-Reply-To: <291322.rc1503823212@nixpkgs.nixlore.dev>
References: <291322@nixpkgs.nixlore.dev> <291322.rc1503823212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291322#discussion_r1513169155
X-GitHub-Login: CryoMyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elf-info/package.nix b/pkgs/by-name/el/elf-info/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = with lib; {
> +    description = "Inspect and dissect an ELF file with pretty formatting";
> +    homepage = "https://github.com/kevin-lesenechal/elf-info";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ viperML ];
> +    mainProgram = "elf";
> +  };
> +}

there's literally nothing wrong with with lib;
it's such an ubiquitous attrset that there's no ambiguity where a binding comes from
