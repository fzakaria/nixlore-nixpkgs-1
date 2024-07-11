From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: split fetch-deps script to new file
Date: Thu, 11 Jul 2024 20:13:11 +0000
Message-ID: <316362.rc1674634451@nixpkgs.nixlore.dev>
In-Reply-To: <316362.rc1674555432@nixpkgs.nixlore.dev>
References: <316362@nixpkgs.nixlore.dev> <316362.rc1674555432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316362#discussion_r1674634451
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/fetchDeps.sh b/pkgs/build-support/dotnet/build-dotnet-module/fetchDeps.sh
> @@ -0,0 +1,110 @@
> +@shell@

Done, and I've updated the diff in the original description.
