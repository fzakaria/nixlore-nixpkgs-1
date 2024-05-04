From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/backport: Add checkboxes for acceptable and unacceptable changes
Date: Sat, 04 May 2024 13:46:48 +0000
Message-ID: <309032.rc1589990674@nixpkgs.nixlore.dev>
In-Reply-To: <309032.patch.6967082ef4b7@nixpkgs.nixlore.dev>
References: <309032@nixpkgs.nixlore.dev> <309032.patch.6967082ef4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309032#discussion_r1589990674
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -484,13 +484,15 @@ The oldest supported release (`YYMM`) can be found using
> [...]
> +
>  Here are some examples of backwards-compatible changes that are okay to backport:
>  - ✔️ New packages, modules and functions
>  - ✔️ Security fixes
>  - ✔️ Package version updates
>    - ✔️ Patch versions with fixes
> -  - ✔️ Minor versions with new functionality, but no breaking changes
> +  - ✔️ Minor versions with new functionality, verified to include no breaking changes

I've still seen plenty of cases where people think they have verified there are no breaking changes when there are. I think people have a very limited idea of what a "breaking change" is. Perhaps we should talk more about "behaviour changes"?

Though I'd personally remove this line entirely, because people often use this as a green light for backporting x.y releases, citing "semantic versioning", even though x.y releases can be quite significant for a lot of projects.
