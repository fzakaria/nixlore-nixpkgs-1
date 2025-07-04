From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbvisualizer: 25.2.6 -> 26.1.1
Date: Fri, 04 Jul 2025 16:52:07 +0000
Message-ID: <419548.c3036875192@nixpkgs.nixlore.dev>
In-Reply-To: <419548@nixpkgs.nixlore.dev>
References: <419548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419548#issuecomment-3036875192
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a general thing, aka you will never be able to use the auto-updated PR?

In this case you can add a disabling comment to the file (see https://wiki.nixos.org/wiki/Nixpkgs/Update_Scripts at the bottom). Then there will be no more such auto-updates.
