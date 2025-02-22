From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Sat, 22 Feb 2025 06:48:54 +0000
Message-ID: <383115.rc1966458268@nixpkgs.nixlore.dev>
In-Reply-To: <383115.patch.d746fb0d33f0@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev> <383115.patch.d746fb0d33f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#discussion_r1966458268
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/init-deps.gradle b/pkgs/development/tools/build-managers/gradle/init-deps.gradle
> @@ -1,10 +0,0 @@
> -gradle.projectsLoaded {

It should be replaced with a task that indicates the migration steps for out-of-tree projects. Update scripts usually require a bit of manual work anyway so it's fine to break backwards compatibility right away, but it should be explained.
