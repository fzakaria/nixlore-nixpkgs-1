From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tftui: init at v0.9
Date: Tue, 12 Dec 2023 16:52:11 +0000
Message-ID: <272013.rc1424302181@nixpkgs.nixlore.dev>
In-Reply-To: <272013.rc1422309029@nixpkgs.nixlore.dev>
References: <272013@nixpkgs.nixlore.dev> <272013.rc1422309029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272013#discussion_r1424302181
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tftui/package.nix b/pkgs/by-name/tf/tftui/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    requests
> +    textual
> +  ];
> +
> +  meta = with lib; {
> +    description = "A powerful textual GUI that empowers users to effortlessly view and interact with their Terraform state";
> +    homepage = "https://github.com/idoavrah/terraform-tui";
> +    changelog = "https://github.com/idoavrah/terraform-tui/releases/tag/${tag}";

Remnant of first iteration from an earlier PR (for 0.8).
