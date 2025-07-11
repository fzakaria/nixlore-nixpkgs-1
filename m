From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: fix using Nix API with overlays
Date: Fri, 11 Jul 2025 22:22:56 +0000
Message-ID: <420618.c3064050712@nixpkgs.nixlore.dev>
In-Reply-To: <420618@nixpkgs.nixlore.dev>
References: <420618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420618#issuecomment-3064050712
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the delay. I intend to test this but i'm in a weird spot where my primary system can't do it very well. Trying to get moved over to a new device but I was in the middle of refactoring some of my config/infra stuff and I'm just a bit stuck until I can finish. I thought I would finish last weekend but didn't quite.

It makes sense and I would be okay approving if the passthru had run clean I think. I hate to ask for a rebase since I personally always screw them up and end up notifying everyone, but can you try that or close and reopen since my version bump should have fixed the ix eval issue cited in the skip states for these?
