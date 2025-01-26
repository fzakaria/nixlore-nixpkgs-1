From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: move to openexr_3
Date: Sun, 26 Jan 2025 20:38:51 +0000
Message-ID: <375166.c2614582767@nixpkgs.nixlore.dev>
In-Reply-To: <375166@nixpkgs.nixlore.dev>
References: <375166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375166#issuecomment-2614582767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching everything at once has a good possibility to cause regressions. If we switch everything over already that is safe, it is easier to spot regressions early.
