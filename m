From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pymiele: 0.2.0 -> 0.3.6
Date: Fri, 25 Apr 2025 15:34:59 +0000
Message-ID: <401406.c2830758324@nixpkgs.nixlore.dev>
In-Reply-To: <401406@nixpkgs.nixlore.dev>
References: <401406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401406#issuecomment-2830758324
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version doesn't work with the existing `home-assistant-custom-components.miele` integration. It was designed for the new core integration. See:

- https://github.com/astrandb/miele/pull/662#pullrequestreview-2761528567
- https://github.com/home-assistant/core/pull/142498

I think we may want to hold off on this update for now, and perform it alongside the Home Assistant 2025.5 update.
