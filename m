From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fetch{rpm,deb}: init
Date: Mon, 25 Nov 2024 23:45:32 +0000
Message-ID: <359152.c2499261327@nixpkgs.nixlore.dev>
In-Reply-To: <359152@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152#issuecomment-2499261327
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a motivating example (say, Slack or Zoom or something) for these derivation factories?

Yes. The `unpackPhase` for all `.deb`-sourced and `.rpm`-sourced packages (mostly printer drivers it appears) is basically identical; this avoids some code duplication. If you want, I can touch a few packages to demonstrate.
