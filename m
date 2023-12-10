From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tftui: init at v0.9
Date: Sun, 10 Dec 2023 20:07:19 +0000
Message-ID: <272013.rc1421808752@nixpkgs.nixlore.dev>
In-Reply-To: <272013.rc1414486188@nixpkgs.nixlore.dev>
References: <272013@nixpkgs.nixlore.dev> <272013.rc1414486188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272013#discussion_r1421808752
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tftui/package.nix b/pkgs/by-name/tf/tftui/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    posthog
> +    pyperclip
> +    requests
> +    textual
> +  ];
> +
> +  meta = with lib; {
> +    description = "A powerful textual GUI that empowers users to effortlessly view and interact with their Terraform state.";

Good catch, thanks.
