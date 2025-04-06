From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] better-commits: init at 1.16.1
Date: Sun, 06 Apr 2025 01:16:56 +0000
Message-ID: <396449.rc2030007407@nixpkgs.nixlore.dev>
In-Reply-To: <396449.rc2030005663@nixpkgs.nixlore.dev>
References: <396449@nixpkgs.nixlore.dev> <396449.rc2030005663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396449#discussion_r2030007407
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-commits/package.nix b/pkgs/by-name/be/better-commits/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script {};
> +
> +  meta = with lib; {
> +    description = "CLI for creating better commits following the conventional commits specification";
> +    homepage = "https://github.com/Everduin94/better-commits";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ilarvne];

Thanks for the feedback, @haylinmoore ! Ive pushed the requested changes. Please let me know if anything else is needed!
