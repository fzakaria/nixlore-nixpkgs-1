From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: 8.0.4 -> 8.0.6
Date: Mon, 03 Feb 2025 08:03:14 +0000
Message-ID: <377915.rc1938939056@nixpkgs.nixlore.dev>
In-Reply-To: <377915.rc1938915840@nixpkgs.nixlore.dev>
References: <377915@nixpkgs.nixlore.dev> <377915.rc1938915840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377915#discussion_r1938939056
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
> @@ -80,16 +81,20 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    propagatedBuildInputs = [ fontconfig ];

Only work on juceaide version
