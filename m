From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadwaita: increase tests timeout to 300 seconds
Date: Wed, 21 May 2025 14:45:26 +0000
Message-ID: <409346.c2898232399@nixpkgs.nixlore.dev>
In-Reply-To: <409346@nixpkgs.nixlore.dev>
References: <409346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409346#issuecomment-2898232399
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to disable the timeout entirely?

It is possible, `--timeout-multiplier 0` should do the trick.
But I'm not sure if it's desirable. At some point, a test might actually hang.
