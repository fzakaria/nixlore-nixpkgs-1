From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] dotnet: add override mechanism for nuget packages
Date: Fri, 06 Sep 2024 13:32:50 +0000
Message-ID: <339953.rc1747134696@nixpkgs.nixlore.dev>
In-Reply-To: <339953.patch.cc9c59c4780a@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev> <339953.patch.cc9c59c4780a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953#discussion_r1747134696
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -114,23 +111,35 @@ let
> [...]
> +      "runtimeId"
> +      "disabledTests"
> +      "testProjectFile"
> +      "buildType"
> +      "selfContainedBuild"
> +      "useDotnet"
> +      "useAppHost"
> +    ]

:heart:
