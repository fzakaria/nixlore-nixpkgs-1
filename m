From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: init at 0.15.3
Date: Tue, 26 Mar 2024 18:58:20 +0000
Message-ID: <299257.rc1539936582@nixpkgs.nixlore.dev>
In-Reply-To: <299257.rc1539912187@nixpkgs.nixlore.dev>
References: <299257@nixpkgs.nixlore.dev> <299257.rc1539912187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299257#discussion_r1539936582
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/itsycal/default.nix b/pkgs/os-specific/darwin/itsycal/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Itsycal is a tiny menu bar calendar";
> +    homepage = "https://www.mowglii.com/itsycal/";
> +    license = lib.licenses.free;

I think you're looking at the old commit as it's `free` on commit 52269f864923947582e230028dbec096cafdee78 although I will change to mit
