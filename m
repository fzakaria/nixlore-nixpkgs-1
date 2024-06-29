From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: add tfkhdyt, urban-cli: init at 0.2.4
Date: Sat, 29 Jun 2024 05:10:48 +0000
Message-ID: <322576.rc1659591008@nixpkgs.nixlore.dev>
In-Reply-To: <322576.patch.88309205355e@nixpkgs.nixlore.dev>
References: <322576@nixpkgs.nixlore.dev> <322576.patch.88309205355e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322576#discussion_r1659591008
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/urban-cli/package.nix b/pkgs/by-name/ur/urban-cli/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  vendorHash = "sha256-fEZzX+ecSWKITXczcwm5BGw5OWuixa4XKrEx8z0pxXQ=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = with lib; {

better to avoid `with lib`.
