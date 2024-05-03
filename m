From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freebsd: Separate package set contents from construction
Date: Fri, 03 May 2024 04:16:32 +0000
Message-ID: <308138.rc1588650702@nixpkgs.nixlore.dev>
In-Reply-To: <308138.rc1588650202@nixpkgs.nixlore.dev>
References: <308138@nixpkgs.nixlore.dev> <308138.rc1588650202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308138#discussion_r1588650702
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/versions.nix b/pkgs/os-specific/bsd/freebsd/versions.nix

Can also rename this to `default.nix`, signifying it's the "entry point" file for this directory.
