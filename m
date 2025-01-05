From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsa-ucm-conf: fix hardcoded FHS paths
Date: Sun, 05 Jan 2025 12:53:02 +0000
Message-ID: <371108.c2571616629@nixpkgs.nixlore.dev>
In-Reply-To: <371108@nixpkgs.nixlore.dev>
References: <371108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371108#issuecomment-2571616629
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seem to be a few `/sbin/` references, too: https://github.com/search?q=repo%3Aalsa-project%2Falsa-ucm-conf%20%2Fbin%2F&type=code

Not sure if they can/should be replaced, though.
