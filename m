From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Mon, 24 Feb 2025 08:59:45 +0000
Message-ID: <383115.rc1967233622@nixpkgs.nixlore.dev>
In-Reply-To: <383115.rc1966458268@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev> <383115.rc1966458268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#discussion_r1967233622
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/init-deps.gradle b/pkgs/development/tools/build-managers/gradle/init-deps.gradle
> @@ -1,10 +0,0 @@
> -gradle.projectsLoaded {

Can you elaborate some more what kind of problem you see for out-of-tree projects? As far as I can tell the Gradle build support does not give access to the init script directly. How would an out-of-tree project be using this?
