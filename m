From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: 122.0.6261.111 -> 122.0.6261.128, chromedriver: 122.0.6261.94 -> 122.0.6261.128
Date: Wed, 13 Mar 2024 21:57:27 +0000
Message-ID: <295630.rc1523962707@nixpkgs.nixlore.dev>
In-Reply-To: <295630.patch.6df42f6129c5@nixpkgs.nixlore.dev>
References: <295630@nixpkgs.nixlore.dev> <295630.patch.6df42f6129c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295630#discussion_r1523962707
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/get-commit-message.py b/pkgs/applications/networking/browsers/chromium/get-commit-message.py
> @@ -13,7 +13,8 @@
>  import feedparser
>  import requests
> 
> -feed = feedparser.parse('https://chromereleases.googleblog.com/feeds/posts/default')
> +# Official rss/atom feed taken from <https://chromereleases.googleblog.com/>'s html source (<link type="application/atom+xml">)
> +feed = feedparser.parse('https://www.blogger.com/feeds/8982037438137564684/posts/default')

Lets just hope Google in their infinite wisdom doesn't change this to some other URL soon :)
