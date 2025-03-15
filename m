From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Sat, 15 Mar 2025 18:40:50 +0000
Message-ID: <388939.rc1997214037@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc1996980659@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc1996980659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r1997214037
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.nix b/nixos/modules/services/mail/postal.nix
> @@ -0,0 +1,926 @@
> [...]
> +      type = types.int;
> +      default = 1;
> +      description = "Number of workers to handle incoming and outgoing e-mail, to increase if you process lots of e-mails.";
> +    };
> +
> +    # All postal config is exposed here, except secrets and postalStaticConfig attributes (declared above)
> +    # https://github.com/postalserver/postal/blob/main/doc/config/yaml.yml
> +    config = {

Oh I didn't know about this, it's great! I removed a lot of the module options that should rarely be used, thanks!
