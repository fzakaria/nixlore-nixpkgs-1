From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratchet: init at 0.9.2
Date: Fri, 17 May 2024 13:41:25 +0000
Message-ID: <311799.rc1605028074@nixpkgs.nixlore.dev>
In-Reply-To: <311799.rc1604260551@nixpkgs.nixlore.dev>
References: <311799@nixpkgs.nixlore.dev> <311799.rc1604260551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311799#discussion_r1605028074
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratchet/package.nix b/pkgs/by-name/ra/ratchet/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Ratchet: A tool for securing CI/CD workflows with version pinning.";
> +    mainProgram = "ratchet";
> +    downloadPage = "https://github.com/sethvargo/ratchet";
> +    homepage = "https://github.com/sethvargo/ratchet";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [cameronraysmith];

Thank you for this pointer. I previously formatted with alejandra. I'll update with the recommended formatter.

https://github.com/NixOS/nixpkgs/pull/311799/commits/d66286f6880cff3c158cc3bea10f54ab2735a32e
