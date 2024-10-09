From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openwebrxplus: init at 1.2.70
Date: Wed, 09 Oct 2024 22:47:08 +0000
Message-ID: <347566.rc1794324827@nixpkgs.nixlore.dev>
In-Reply-To: <347566.rc1794148968@nixpkgs.nixlore.dev>
References: <347566@nixpkgs.nixlore.dev> <347566.rc1794148968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347566#discussion_r1794324827
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openwebrxplus/package.nix b/pkgs/by-name/op/openwebrxplus/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/luarvique/openwebrx";
> +    description =
> +      "A simple DSP library and command-line tool for Software Defined Radio";
> +    mainProgram = "openwebrx";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ arcnmx kittywitch ] ++ teams.c3d2.members;

That's right, thank you!

Sandro, me, et al. are the c3d2 team who already maintain the openwebrx package.
