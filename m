From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.decora-wifi: init at 1.4
Date: Sun, 30 Mar 2025 09:40:46 +0000
Message-ID: <394560.rc2020110580@nixpkgs.nixlore.dev>
In-Reply-To: <394560.r2727848520@nixpkgs.nixlore.dev>
References: <394560@nixpkgs.nixlore.dev> <394560.r2727848520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394560#discussion_r2020110580
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/decora_wifi/default.nix b/pkgs/development/python-modules/decora_wifi/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = with python313Packages; [ requests ];
> +
> +  meta = with lib; {
> +    description = "Python library for controlling Leviton Decora Smart Wi-Fi devices";
> +    homepage = "https://github.com/abmantis/decora-wifi";
> +    license = licenses.mit;  # Verify the license

So, did you? :)
