From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jotta-cli: init jotta-cli
Date: Wed, 10 Apr 2024 05:49:16 +0000
Message-ID: <302570.rc1558880139@nixpkgs.nixlore.dev>
In-Reply-To: <302570.rc1557574775@nixpkgs.nixlore.dev>
References: <302570@nixpkgs.nixlore.dev> <302570.rc1557574775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302570#discussion_r1558880139
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jotta-cli.md b/nixos/modules/services/networking/jotta-cli.md
> @@ -0,0 +1,17 @@
> +# Jottacloud Command-line Tool {#module-services-jotta-cli}

What if I remove the doc file, but explain in the `description` of `enable` that this module starts a daemon and makes the client available in system packages?
