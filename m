From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Mon, 29 Sep 2025 14:38:57 +0000
Message-ID: <388939.rc2388236906@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2373140320@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2373140320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2388236906
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.md b/nixos/modules/services/mail/postal.md
> @@ -0,0 +1,112 @@
> [...]
> +  };
> +
> +  # needed because we changed the certificate group owner
> +  users.users.nginx.extraGroups = [ "postal" ];
> +}
> +```
> +
> +Create the initial user using the cli:

After consideration I'm still not sure it's worth it, there is quite a few imperative steps to do to finalise the installation and have emails working (in the app and with DNS configuration). I'll wait for your feedback before proceeding further.

I think I addressed all your points, I will rebase the branch and wait for your feedback. Thanks again for your help!
