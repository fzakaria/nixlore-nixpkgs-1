From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zapzap: init at 4.5.5.2
Date: Tue, 21 Nov 2023 10:27:39 +0000
Message-ID: <268553.rc1400358228@nixpkgs.nixlore.dev>
In-Reply-To: <268553.rc1400323410@nixpkgs.nixlore.dev>
References: <268553@nixpkgs.nixlore.dev> <268553.rc1400323410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268553#discussion_r1400358228
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    repo = "zapzap";
> +    rev = version;
> +    hash = "sha256-8IeFGTI+5kbeFGqH5DpHCY8pqzGhE48hPCEIKIe7jAM=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    setuptools
> +    dbus-python

I tried to follow your suggestion, but I'm not a hundred percent sure that I understood.
