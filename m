From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch flutter 3.13.4
Date: Fri, 20 Oct 2023 12:55:39 +0000
Message-ID: <262188.rc1366938402@nixpkgs.nixlore.dev>
In-Reply-To: <262188.patch.68b79079220d@nixpkgs.nixlore.dev>
References: <262188@nixpkgs.nixlore.dev> <262188.patch.68b79079220d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262188#discussion_r1366938402
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/patches/flutter3/set-flutter-gradle-cache.patch b/pkgs/development/compilers/flutter/patches/flutter3/set-flutter-gradle-cache.patch
> @@ -0,0 +1,45 @@
> +Patch the gradle calls within flutter android code to explicitly 
> +set --project-cache-dir from FLUTTER_GRADLE_PROJECT_CACHE

What are the `FLUTTER_GRADLE_PROJECT_CACHE` and `FLUTTER_GRADLE_PLUGIN_BUILDDIR` environment variables? I couldn't find anything about them by search on GitHub (0 results). Did you make them up?

If you did, where are they being set? And should we set them in the wrapper?
