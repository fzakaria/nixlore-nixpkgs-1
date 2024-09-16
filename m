From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Mon, 16 Sep 2024 14:16:48 +0000
Message-ID: <336824.rc1761252795@nixpkgs.nixlore.dev>
In-Reply-To: <336824.rc1761208018@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev> <336824.rc1761208018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#discussion_r1761252795
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix

I think ideally we'd want to reuse as much of this as possible, so maybe there would still be common code here?  And would we want `avalonia` to point to latest?  

I'm not sure of the best way to do this in `by-name` to be honest.
