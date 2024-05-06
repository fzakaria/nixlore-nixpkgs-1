From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creality-print: init at 4.3.7
Date: Mon, 06 May 2024 11:05:36 +0000
Message-ID: <308854.rc1590861833@nixpkgs.nixlore.dev>
In-Reply-To: <308854.patch.693cbc763889@nixpkgs.nixlore.dev>
References: <308854@nixpkgs.nixlore.dev> <308854.patch.693cbc763889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308854#discussion_r1590861833
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -619,6 +619,12 @@
>      githubId = 4296804;
>      name = "Alex Franchuk";
>    };
> +  afresquet = {
> +    email = "29437693+afresquet@users.noreply.github.com";

I'm not too sure about this, but I don't think GitHub's noreply emails are allowed. It seems like [Ofborg](https://gist.github.com/GrahamcOfBorg/0fbdb21923752d8e82076b6a58b94206#file-ofborg-eval-lib-tests-L86) isn't happy about this either, so I think it would be best to provide a normal email or just omit the email if you don't want to share your email.
