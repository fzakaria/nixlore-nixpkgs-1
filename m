From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jotta-cli: init jotta-cli
Date: Tue, 09 Apr 2024 19:22:59 +0000
Message-ID: <302570.rc1558175302@nixpkgs.nixlore.dev>
In-Reply-To: <302570.rc1557574775@nixpkgs.nixlore.dev>
References: <302570@nixpkgs.nixlore.dev> <302570.rc1557574775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302570#discussion_r1558175302
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jotta-cli.md b/nixos/modules/services/networking/jotta-cli.md
> @@ -0,0 +1,17 @@
> +# Jottacloud Command-line Tool {#module-services-jotta-cli}

The reporter (of the issue that this PR comes from) read the Arch Linux instructions (probably in lack of anything for NixOS), which refers to a script for setting up a systemd unit that is bundled with the AUR package, which is not (and should not be) available in the Nixpkgs package. So mentioning something about the existence of this setting in the manual might address that for later users. On the other hand, if searching up options is a given, then I agree that there's not much special going on NixOS-wise here, and we can drop the docs.
