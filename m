From: "tobifroe" <tobifroe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-blueprint: init at 0.8.1
Date: Fri, 01 Nov 2024 07:17:11 +0000
Message-ID: <352704.rc1825499886@nixpkgs.nixlore.dev>
In-Reply-To: <352704.rc1825421216@nixpkgs.nixlore.dev>
References: <352704@nixpkgs.nixlore.dev> <352704.rc1825421216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352704#discussion_r1825499886
X-GitHub-Login: tobifroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-blueprint/package.nix b/pkgs/by-name/go/go-blueprint/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  vendorHash = "sha256-WBzToupC1/O70OYHbKk7S73OEe7XRLAAbY5NoLL7xvw=";
> +
> +  meta = {
> +    description = "Initialize Go projects using popular frameworks";
> +    homepage = "https://github.com/Melkeydev/go-blueprint";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ tobifroe ];

Fixed
