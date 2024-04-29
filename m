From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quill-cpp: init at 3.8.0
Date: Mon, 29 Apr 2024 19:57:54 +0000
Message-ID: <306840.rc1583663729@nixpkgs.nixlore.dev>
In-Reply-To: <306840.rc1583574558@nixpkgs.nixlore.dev>
References: <306840@nixpkgs.nixlore.dev> <306840.rc1583574558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306840#discussion_r1583663729
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quill-cpp/package.nix b/pkgs/by-name/qu/quill-cpp/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A high-performance, cross-platform logging library";
> +    homepage = "https://github.com/odygrd/quill";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.vaci ];
> +    sourceProvenance = [

> The presence of a particular sourceType in a package’s meta.sourceProvenance list indicates that the package contains some components falling into that category, though the absence of that sourceType does not guarantee the absence of that category of sourceType in the package’s contents. A package with no meta.sourceProvenance set implies it has no known sourceTypes other than fromSource.

In https://nixos.org/manual/nixpkgs/unstable/#lib.sourceTypes.fromSource
