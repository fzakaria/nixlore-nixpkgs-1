From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] better-control: init at 6.11.6
Date: Thu, 03 Apr 2025 07:10:23 +0000
Message-ID: <395656.rc2026345726@nixpkgs.nixlore.dev>
In-Reply-To: <395656.rc2026343437@nixpkgs.nixlore.dev>
References: <395656@nixpkgs.nixlore.dev> <395656.rc2026343437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395656#discussion_r2026345726
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-control/package.nix b/pkgs/by-name/be/better-control/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +          python3Packages.pygobject3
> +        ]
> +      }" \
> +      --set PYTHONPATH "$PYTHONPATH:${python3Packages.pygobject3}/${python3.sitePackages}" \
> +      --set DBUS_SYSTEM_BUS_ADDRESS "unix:path=/run/dbus/system_bus_socket"
> +  '';
> +
> +  meta = with lib; {

There's no need to reply to every feedback either, especially with comments like the one you just made. It sends notifications to all the people participating here for nothing. What you could do instead, is to just make the commit and we will all be notified and give another review.
