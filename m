From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.websockets: disable failing test
Date: Sun, 05 Jan 2025 18:40:03 +0000
Message-ID: <371123.c2571715433@nixpkgs.nixlore.dev>
In-Reply-To: <371123@nixpkgs.nixlore.dev>
References: <371123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371123#issuecomment-2571715433
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like upstream doesn’t want us running these tests at all…

If we’re going to keep doing so, then maybe we could move some of that `patchPhase` over to `disabledTests`?
