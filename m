From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sharkey wip (dont merge yet)
Date: Wed, 20 Mar 2024 14:18:00 +0000
Message-ID: <296697.rc1532162824@nixpkgs.nixlore.dev>
In-Reply-To: <296697.rc1527689231@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev> <296697.rc1527689231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697#discussion_r1532162824
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sharkey.md b/nixos/modules/services/networking/sharkey.md
> @@ -0,0 +1,64 @@
> +# Sharkey {#module-services-sharkey}
> +
> +[Sharkey](https://joinsharkey.org) is a feature-rich ActivityPub microblogging server forked from Misskey.
> +
> +## Service configuration {#modules-services-sharkey-service-configuration}
> +
> +The YAML configuration file required by Sharkey is generated automatically from
> +[{option}`services.sharkey.settings`](options.html#opt-services.akkoma.settings).

oversight
