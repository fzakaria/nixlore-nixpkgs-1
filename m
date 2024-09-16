From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Mon, 16 Sep 2024 13:52:40 +0000
Message-ID: <336824.rc1761208018@nixpkgs.nixlore.dev>
In-Reply-To: <336824.patch.e33bdf892195@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev> <336824.patch.e33bdf892195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#discussion_r1761208018
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix

Since we know we'll be packaging multiple major versions of avalonia, shouldn't we put this in a folder suffixed by the version or something?
