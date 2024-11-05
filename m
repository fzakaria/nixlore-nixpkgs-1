From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changedetection-io: 0.46.04 -> 0.47.06
Date: Tue, 05 Nov 2024 20:17:47 +0000
Message-ID: <353534.rc1829950210@nixpkgs.nixlore.dev>
In-Reply-To: <353534@nixpkgs.nixlore.dev>
References: <353534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353534#discussion_r1829950210
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/changedetection-io/default.nix b/pkgs/servers/web-apps/changedetection-io/default.nix
> @@ -5,25 +5,25 @@
> [...]
> +      --replace-warn "apprise==1.9.0" "apprise" \
> +      --replace-warn "cryptography~=42.0.8" "cryptography" \
> +      --replace-warn "dnspython==2.6.1" "dnspython" \
> +      --replace-warn "pytest ~=7.2" "" \
> +      --replace-warn "pytest-flask ~=1.2" "" \
> +      --replace-warn "selenium~=4.14.0" "selenium" \
> +      --replace-warn "werkzeug~=3.0" "werkzeug"
>    '';

please use `pythonRelaxDeps` instead
