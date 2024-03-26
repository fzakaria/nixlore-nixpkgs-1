From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: init at 0.15.3
Date: Tue, 26 Mar 2024 18:46:25 +0000
Message-ID: <299257.rc1539912187@nixpkgs.nixlore.dev>
In-Reply-To: <299257.patch.230b7b808cbf@nixpkgs.nixlore.dev>
References: <299257@nixpkgs.nixlore.dev> <299257.patch.230b7b808cbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299257#discussion_r1539912187
X-GitHub-Login: stepbrobd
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

I can't find any explicit licensing statement on their website, probably we should use `unfree` here?
