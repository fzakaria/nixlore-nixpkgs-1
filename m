From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Update logreader warning description
Date: Thu, 16 Jan 2025 07:41:51 +0000
Message-ID: <372187.rc1917889122@nixpkgs.nixlore.dev>
In-Reply-To: <372187.rc1911967070@nixpkgs.nixlore.dev>
References: <372187@nixpkgs.nixlore.dev> <372187.rc1911967070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372187#discussion_r1917889122
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
> @@ -524,9 +524,6 @@
>    "module-services-nextcloud-known-warnings": [
>      "index.html#module-services-nextcloud-known-warnings"
>    ],
> -  "module-services-nextcloud-warning-logreader": [
> -    "index.html#module-services-nextcloud-warning-logreader"
> -  ],

We could note that the log reader application doesn't crash any more, or whatever the exact reason is for this section to get removed.

It seems this is the perfect situation for the redirects system to handle: something changed that was important enough to show up in the manual, and now that change *must* be made accessible right there in the manual instead of simply disappearing. This is particularly important for users who don't read the commit log (which I suppose are most of them).
