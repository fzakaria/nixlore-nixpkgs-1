From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fragment-mono: init at 1.21
Date: Tue, 27 Aug 2024 19:49:07 +0000
Message-ID: <337557.c2313381563@nixpkgs.nixlore.dev>
In-Reply-To: <337557@nixpkgs.nixlore.dev>
References: <337557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337557#issuecomment-2313381563
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there some OfBorg command someone/me has to run to get it to run/skip those two Darwin tests or is there just a long unskippable queue? This package has no passthru.tests which is what it says it's waiting to run.

It's a long unskippable queue due to having less Darwin machines and the fact that Darwin is slow and not able to be emulated that well.
