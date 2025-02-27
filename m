From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Thu, 27 Feb 2025 08:33:50 +0000
Message-ID: <383115.rc1973111234@nixpkgs.nixlore.dev>
In-Reply-To: <383115.rc1966458268@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev> <383115.rc1966458268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#discussion_r1973111234
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/init-deps.gradle b/pkgs/development/tools/build-managers/gradle/init-deps.gradle
> @@ -1,10 +0,0 @@
> -gradle.projectsLoaded {

Fair enough. I'll add it back again. I thought this is what people would expect when using `unstable`. What is the timeline for completely removing it after this PR is merged?
