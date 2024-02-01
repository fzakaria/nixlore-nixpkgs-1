From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] wordpressPackages: update and add license information
Date: Thu, 01 Feb 2024 16:18:49 +0000
Message-ID: <285238.rc1474731940@nixpkgs.nixlore.dev>
In-Reply-To: <285238.r1856918456@nixpkgs.nixlore.dev>
References: <285238@nixpkgs.nixlore.dev> <285238.r1856918456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285238#discussion_r1474731940
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
> @@ -6,10 +6,10 @@
> [...]
> -    "path": "akismet/tags/5.3",
> -    "rev": "2991242",
> -    "sha256": "1i7y09x2aikndf80wl7xv65m71nv5s0w6jcadpp0dsyzp2m3gjnn",
> -    "version": "5.3"
> +    "path": "akismet/tags/5.3.1",
> +    "rev": "3023195",
> +    "sha256": "0ma1d7s535bcjs8x7shzx0qxhxm4cw028rf55l26pkxpw5s7mfvv",
> +    "version": "5.3.1"

What's up with all of these lockfile changes? Is this an update? If so, that should happen in a separate commit and perhaps even a separate PR.
