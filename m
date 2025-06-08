From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Sun, 08 Jun 2025 10:03:21 +0000
Message-ID: <387625.rc2134592703@nixpkgs.nixlore.dev>
In-Reply-To: <387625.rc1986124486@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.rc1986124486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r2134592703
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14091,6 +14091,11 @@
>      github = "m00wl";
>      githubId = 46034439;
>    };
> +  m0ustach3 = {

No problem :)
(GitHub will also eventually garbage-collect commits that have been force-pushed over, but it may be a while.)

I recommend enabling GitHub’s [option][1] to automatically warn and reject pushes that contain your private email.

[1]: https://docs.github.com/en/account-and-profile/setting-up-and-managing-your-personal-account-on-github/managing-email-preferences/blocking-command-line-pushes-that-expose-your-personal-email-address
