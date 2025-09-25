From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Thu, 25 Sep 2025 10:58:37 +0000
Message-ID: <388939.rc2378672002@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2373130590@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2373130590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2378672002
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.md b/nixos/modules/services/mail/postal.md
> @@ -0,0 +1,112 @@
> [...]
> +    aQIhALHQuRQc52ecljm/wbFJ7HNvsM3mFYl5xrzfxMLPyZVBAiBLaPHzo36GNv7K
> +    m7Exco997mq9jJrfn3VhFtwbJmRE0QIhAM7fzud2xue48DlTvvD7TsrjyGGw+Tha
> +    Vn45rvYNYAyq
> +    -----END PRIVATE KEY-----
> +  '';
> +
> +in {
> +  networking.firewall.allowedTCPPorts = [ 443 ];

Fixed in https://github.com/NixOS/nixpkgs/pull/388939/commits/29ff31fde8f30c3d56e0638f0e0d7d4997c58d4d
