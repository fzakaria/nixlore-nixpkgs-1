From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: 3.0.10.1567 -> 4.0.0.748
Date: Mon, 01 Jan 2024 16:01:06 +0000
Message-ID: <278050.c1873381598@nixpkgs.nixlore.dev>
In-Reply-To: <278050@nixpkgs.nixlore.dev>
References: <278050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278050#issuecomment-1873381598
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Open questions from my side:
- The 4.x release claims to not need mono, so I tried switching the wrapper script to `dotnet-runtime` like `radarr`, but didn't get it working, and in the meantime the program appears to launch find as-is
- Unsure if the on-disk config is compatible, and whether it's therefore potentially necessary to tag the config version
