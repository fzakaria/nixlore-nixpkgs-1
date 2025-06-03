From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fittrackee: 0.9.10 -> 0.10.2
Date: Tue, 03 Jun 2025 20:21:46 +0000
Message-ID: <413109.rc2124857442@nixpkgs.nixlore.dev>
In-Reply-To: <413109.rc2121882689@nixpkgs.nixlore.dev>
References: <413109@nixpkgs.nixlore.dev> <413109.rc2121882689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413109#discussion_r2124857442
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dramatiq-abort/default.nix b/pkgs/development/python-modules/dramatiq-abort/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "dramatiq_abort" ];
> +
> +  meta = with lib; {
> +    description = "Dramatiq extension to abort message";
> +    homepage = "https://github.com/Flared/dramatiq-abort";
> +    license = licenses.lgpl3;

tbh I'm not sure. The [License](https://github.com/Flared/dramatiq-abort/blob/f5d3c7bed814fa944204e1ac398dd2a6bbadaa46/LICENSE#L9) is specifically showing up in github as GPL 3 and the author has no "plus" in their docs. If plus is the default, I'm happy to change this. I just don't know.
