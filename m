From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Thu, 27 Feb 2025 17:08:11 +0000
Message-ID: <383115.rc1974008457@nixpkgs.nixlore.dev>
In-Reply-To: <383115.rc1966457887@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev> <383115.rc1966457887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#discussion_r1974008457
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
> @@ -163,7 +163,7 @@ The Gradle setup hook accepts the following environment variables:
>    the package if `doCheck` is set to `true`. Defaults to `test`.
>  - `gradleUpdateTask` - the Gradle task (or tasks) to be used for

Ok thanks for clearing that up! I think it's fair to mark this as resolved with the explicit help task included.
