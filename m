From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] textlsp: init at 0.3.2
Date: Fri, 07 Feb 2025 22:13:33 +0000
Message-ID: <380099.rc1947263549@nixpkgs.nixlore.dev>
In-Reply-To: <380099.patch.1bebfb87fa26@nixpkgs.nixlore.dev>
References: <380099@nixpkgs.nixlore.dev> <380099.patch.1bebfb87fa26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380099#discussion_r1947263549
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/language-tool-python/default.nix b/pkgs/development/python-modules/language-tool-python/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "language-tool-python";
> +  version = "2.8.2";
> +  pyproject = true;
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "language_tool_python";
> +    hash = "sha256-ZAG7WSSNHZTb1ExyDvz2pwhRT2wV+dN9lJTZhOjikL8=";
> +  };

see above
