From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lang: init at 0.3.1-alpha
Date: Thu, 23 May 2024 11:59:20 +0000
Message-ID: <313774.rc1611568998@nixpkgs.nixlore.dev>
In-Reply-To: <313774.rc1611070980@nixpkgs.nixlore.dev>
References: <313774@nixpkgs.nixlore.dev> <313774.rc1611070980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313774#discussion_r1611568998
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-lang/package.nix b/pkgs/by-name/am/amber-lang/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    substituteInPlace src/compiler.rs \
> +      --replace "/bin/bash" "${bash}/bin/bash"
> +  '';
> +
> +  # FIXME: currently most tests are broken, this program is still under active
> +  # development, so this is /okay/, but we should occasionally check if the
> +  # situation improves.
> +  checkFlags =

I just tested that, and also works for me, very nice :D
