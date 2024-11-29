From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-2411: `lib` release notes
Date: Fri, 29 Nov 2024 22:00:52 +0000
Message-ID: <359887.rc1863956976@nixpkgs.nixlore.dev>
In-Reply-To: <359887.rc1863936199@nixpkgs.nixlore.dev>
References: <359887@nixpkgs.nixlore.dev> <359887.rc1863936199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359887#discussion_r1863956976
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -986,3 +982,54 @@ content initially copied from the community wiki. The wiki enhances the official
>  existing resources and providing a categorization system for easy navigation, and is guided by a new "Manual
>  of Style" — a contribution guide and enhanced templates. It offers a wealth of new information, including
>  articles on applications, desktop environments, and a growing number of translations in multiple languages.
> +
> +## Nixpkgs Library {#sec-release-24.11-lib}

That was a poor choice of words. What I meant is they are changes directly relating to the release, with additions, breakages, etc. being listed that will immediately affect users. I think it would be nice to keep those together with the NixOS equivalents, rather than have them split by what is more like a general update on a complementary resource
