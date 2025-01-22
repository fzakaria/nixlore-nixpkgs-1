From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-manager: init at 1.5.2
Date: Wed, 22 Jan 2025 08:38:11 +0000
Message-ID: <372403.rc1924911336@nixpkgs.nixlore.dev>
In-Reply-To: <372403.rc1924899246@nixpkgs.nixlore.dev>
References: <372403@nixpkgs.nixlore.dev> <372403.rc1924899246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372403#discussion_r1924911336
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bs-manager/package.nix b/pkgs/by-name/bs/bs-manager/package.nix
> @@ -0,0 +1,172 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    changelog = "https://github.com/Zagrios/bs-manager/blob/master/CHANGELOG.md";
> +    description = "BSManager: Your Beat Saber Assistant";
> +    homepage = "https://github.com/Zagrios/bs-manager";
> +    license = lib.licenses.gpl3Only;

I was struggling to figure out thee licensee for a bit, I assumed that gpl3Only was correct
