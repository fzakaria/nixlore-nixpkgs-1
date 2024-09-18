From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saucectl: init at 0.183.0
Date: Wed, 18 Sep 2024 18:14:10 +0000
Message-ID: <336737.rc1765502834@nixpkgs.nixlore.dev>
In-Reply-To: <336737.rc1765460035@nixpkgs.nixlore.dev>
References: <336737@nixpkgs.nixlore.dev> <336737.rc1765460035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336737#discussion_r1765502834
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/saucectl/package.nix b/pkgs/by-name/sa/saucectl/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  vendorHash = "sha256-SQveLJzicQSCBwfV3eZyXkArO1wLly1cCvol9PbeEV0=";
> +
> +  checkFlags = [ "-skip=^TestNewRequestWithContext$" ];
> +
> +  meta = {
> +    description = "Command line interface for the Sauce Labs platform";

@brianmcgee  If I recall correctly there was a new standard that drops the dot at the end of the sentence
