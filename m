From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Update logreader warning description
Date: Sat, 11 Jan 2025 11:18:52 +0000
Message-ID: <372187.rc1911967070@nixpkgs.nixlore.dev>
In-Reply-To: <372187@nixpkgs.nixlore.dev>
References: <372187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372187#discussion_r1911967070
X-GitHub-Login: GetPsyched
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

Could you instead prepend an entry here that points to a section in the release notes stating why this was removed?
cc @fricklerhandwerk
