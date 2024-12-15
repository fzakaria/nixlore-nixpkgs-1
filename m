From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcpelauncher-{client,ui-qt}: init at 1.1.2
Date: Sun, 15 Dec 2024 11:34:51 +0000
Message-ID: <365142.rc1885672185@nixpkgs.nixlore.dev>
In-Reply-To: <365142.rc1885548479@nixpkgs.nixlore.dev>
References: <365142@nixpkgs.nixlore.dev> <365142.rc1885548479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365142#discussion_r1885672185
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcpelauncher-client/dont_download_glfw_client.patch b/pkgs/by-name/mc/mcpelauncher-client/dont_download_glfw_client.patch
> @@ -0,0 +1,25 @@
> [...]
> +-include(FetchContent)
> +-
> +-set(GLFW_BUILD_DOCS OFF CACHE BOOL "" FORCE)
> +-set(GLFW_BUILD_TESTS OFF CACHE BOOL "" FORCE)
> +-set(GLFW_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
> +-set(GLFW_INSTALL OFF CACHE BOOL "" FORCE)
> +-
> +-FetchContent_Declare(

This is intentional as it avoids building glfw.
