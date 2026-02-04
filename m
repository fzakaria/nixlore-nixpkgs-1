From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.*: replace version checks
Date: Wed, 04 Feb 2026 23:12:33 +0000
Message-ID: <421842.c3850207870@nixpkgs.nixlore.dev>
In-Reply-To: <421842@nixpkgs.nixlore.dev>
References: <421842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421842#issuecomment-3850207870
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #482961 removed the checks since I had no good idea where to move them. But if we still want it, I would welcome this PR to reintroduce them in an appropriate place.

Also don't know a good place. Maybe we should create a `installCheckPhase` hook?
