From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wfview: init at latest
Date: Thu, 30 Nov 2023 01:31:32 +0000
Message-ID: <269686.rc1410053488@nixpkgs.nixlore.dev>
In-Reply-To: <269686.rc1409990008@nixpkgs.nixlore.dev>
References: <269686@nixpkgs.nixlore.dev> <269686.rc1409990008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269686#discussion_r1410053488
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/wfview/default.nix b/pkgs/applications/radio/wfview/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  version = "1.64";
> +  src = fetchFromGitLab {
> +    owner = "eliggett";
> +    repo = "wfview";
> +    rev = "v${version}";
> +    sha256 = "QdrCji+gktrWfJKf9+yPkmdzfXOMIh4lwG2JA8WVUT8=";
> +  };
> +  patches = [ ./remove-syscalls.patch ];

Nice.

Please provide a comment explaining this.
