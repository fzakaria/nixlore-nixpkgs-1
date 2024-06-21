From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envision: init at 0-unstable-2024-06-23
Date: Fri, 21 Jun 2024 11:56:06 +0000
Message-ID: <321015.rc1648865954@nixpkgs.nixlore.dev>
In-Reply-To: <321015.rc1646840836@nixpkgs.nixlore.dev>
References: <321015@nixpkgs.nixlore.dev> <321015.rc1646840836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321015#discussion_r1648865954
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envision/envision-unwrapped.nix b/pkgs/by-name/en/envision/envision-unwrapped.nix
> @@ -0,0 +1,86 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "UI for building, configuring and running Monado, the open source OpenXR runtime";
> +    homepage = "https://gitlab.com/gabmus/envision";
> +    license = licenses.agpl3Only;
> +    mainProgram = "envision";
> +    maintainers = with maintainers; [ pandapip1 Scrumplex ];

yup ^^
