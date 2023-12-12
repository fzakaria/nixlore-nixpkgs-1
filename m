From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Test for broken URLs in `manpage-urls.json`
Date: Tue, 12 Dec 2023 15:19:42 +0000
Message-ID: <273773.rc1424160289@nixpkgs.nixlore.dev>
In-Reply-To: <273773.rc1424151955@nixpkgs.nixlore.dev>
References: <273773@nixpkgs.nixlore.dev> <273773.rc1424151955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273773#discussion_r1424160289
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/manpage-urls.json b/doc/manpage-urls.json
> @@ -1,5 +1,4 @@
>  {
> -  "gnunet.conf(5)": "https://docs.gnunet.org/users/configuration.html",

Oh thanks!  I forgot this also affects `mkOption` so I only searched in Markdown files  :sweat_smile:
