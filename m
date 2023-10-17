From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.chapterskip: init at unstable-2022-09-08
Date: Tue, 17 Oct 2023 15:43:48 +0000
Message-ID: <261642.rc1362352826@nixpkgs.nixlore.dev>
In-Reply-To: <261642.patch.5b0420769ec0@nixpkgs.nixlore.dev>
References: <261642@nixpkgs.nixlore.dev> <261642.patch.5b0420769ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261642#discussion_r1362352826
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/chapterskip.nix b/pkgs/applications/video/mpv/scripts/chapterskip.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev   = "b26825316e3329882206ae78dc903ebc4613f039";
> +    hash  = "sha256-OTrLQE3rYvPQamEX23D6HttNjx3vafWdTMxTiWpDy90=";
> +  };
> +  outputHash = "sha256-VjaJRfRUoOniN9+zn2HFDv804arcDGQMlcQG8VWMG+o=";
> +  outputHashMode = "recursive";
> +
> +  dontBuild = true;
> +  preferLocalBuild = true;

what does this do?

if it's about building locally instead of cache: this is a small derivation, but it's still a "regular package", so albeit small i wouldn't use preferLocalBuild here, as this is something that makes no sense to not be pulled from cache
