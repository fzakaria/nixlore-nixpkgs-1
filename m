From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] package-assistant: init at 0.9.0
Date: Fri, 15 Nov 2024 18:21:03 +0000
Message-ID: <356232.rc1844289418@nixpkgs.nixlore.dev>
In-Reply-To: <356232.patch.01314bcc6a80@nixpkgs.nixlore.dev>
References: <356232@nixpkgs.nixlore.dev> <356232.patch.01314bcc6a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356232#discussion_r1844289418
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/package-assistant/package.nix b/pkgs/by-name/pa/package-assistant/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = {
> +    description = "Manage your package managers";
> +    longDescription = ''
> +      Provides a consistent CLI interface for all supported package managers,
> +      across multiple OSes, so you don't have to remember the specific syntax on a given system.
> +    '';
> +    homepage = "https://github.com/patryk-s/package-assistant";

Its not my decision to make, but as this is quite an early stage project it might well not get picked up for nixpkgs. NUR may be a better option?
