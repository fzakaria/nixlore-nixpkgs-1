From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beekeeper-studio: 5.3.4 -> 5.5.3, add darwin support
Date: Sun, 23 Nov 2025 01:42:41 +0000
Message-ID: <416866.c3567355044@nixpkgs.nixlore.dev>
In-Reply-To: <416866@nixpkgs.nixlore.dev>
References: <416866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416866#issuecomment-3567355044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also using stdenvNoCC is quite pointless here as we need a cc for patching anyway.
