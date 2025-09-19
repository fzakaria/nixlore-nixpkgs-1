From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktoppr: init at 0.5
Date: Fri, 19 Sep 2025 12:51:04 +0000
Message-ID: <397284.rc2362785201@nixpkgs.nixlore.dev>
In-Reply-To: <397284.rc2362421698@nixpkgs.nixlore.dev>
References: <397284@nixpkgs.nixlore.dev> <397284.rc2362421698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397284#discussion_r2362785201
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desktoppr/0002-Add-support-for-building-with-Swift-Package-Manager.patch b/pkgs/by-name/de/desktoppr/0002-Add-support-for-building-with-Swift-Package-Manager.patch
> @@ -0,0 +1,48 @@
> [...]
> ++            path: "desktoppr",
> ++            exclude: [
> ++                "Info.plist",
> ++                "ToDo.markdown"
> ++            ]
> ++        ),
> ++    ]
> ++)

Oh yeah forgot I can fetch the patch of the PR from GitHub. I'll implement it that way and add the version reading from the main.swift like you suggested.
