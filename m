From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Mon, 24 Feb 2025 09:18:27 +0000
Message-ID: <383115.rc1967259250@nixpkgs.nixlore.dev>
In-Reply-To: <383115.rc1966457887@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev> <383115.rc1966457887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#discussion_r1967259250
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
> @@ -163,7 +163,7 @@ The Gradle setup hook accepts the following environment variables:
>    the package if `doCheck` is set to `true`. Defaults to `test`.
>  - `gradleUpdateTask` - the Gradle task (or tasks) to be used for

I'm confused by your comment. This is the task that users can specify in order to capture dependencies. Why do you think `gradleUpdateTask` is not appropriate anymore?
