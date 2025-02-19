From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetris: init at 0.1.6
Date: Wed, 19 Feb 2025 14:44:58 +0000
Message-ID: <383351.rc1961816208@nixpkgs.nixlore.dev>
In-Reply-To: <383351.rc1961781128@nixpkgs.nixlore.dev>
References: <383351@nixpkgs.nixlore.dev> <383351.rc1961781128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383351#discussion_r1961816208
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetris/package.nix b/pkgs/by-name/te/tetris/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +      url = "https://github.com/Samtay/tetris.git";
> +      sha256 = "sha256-jkzSoAQWeSEG91GWe3WFpLZwK1JK3WWDQkHxeyG4OJ4=";
> +      rev = "0.1.6";
> +      fetchSubmodules = true;
> +    };
> +    isLibrary = true;
> +    isExecutable = true;
> +    libraryHaskellDepends = [

I dont know. I have not much experience with haskell. I actually dont know what these options do. :sweat_smile: 
Have this from an example I found on the Internet. I have removed them, it build and works great without.
