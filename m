From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Brave: add arm64 support
Date: Sat, 30 Mar 2024 18:21:56 +0000
Message-ID: <298042.rc1545473408@nixpkgs.nixlore.dev>
In-Reply-To: <298042.patch.321f34088522@nixpkgs.nixlore.dev>
References: <298042@nixpkgs.nixlore.dev> <298042.patch.321f34088522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298042#discussion_r1545473408
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/update.sh b/pkgs/applications/networking/browsers/brave/update.sh
> @@ -1,5 +1,39 @@
> [...]
> +      pname = "brave";
> +      version = "${latestVersionAmd64}";
> +      url = "https://github.com/brave/brave-browser/releases/download/v${latestVersionAmd64}/brave-browser_${latestVersionAmd64}_amd64.deb";
> +      hash = "${hashAmd64}";
> +      platform = "x86_64-linux";
> +    } else throw "Unsupported platform.";
> +}
> +EOF

Maybe this will make ofborg happy.


```suggestion
}

EOF
```
