From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] ayatana-indicator-sound: init & add to Lomiri
Date: Fri, 24 May 2024 08:53:36 +0000
Message-ID: <314047.c2128988673@nixpkgs.nixlore.dev>
In-Reply-To: <314047@nixpkgs.nixlore.dev>
References: <314047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314047#issuecomment-2128988673
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build itself works:

```
copying path '/nix/store/zi8r4g4l3b6zmr1rf1mcnf3cz07pf6za-ayatana-indicator-sound-24.4.0' from 'https://cache.nixos.org'...
```

But build of some other indicators & vm tests that involve them (including `ayatana-indicator-sound.passthru.tests.vm`) fail until https://github.com/NixOS/nixpkgs/pull/314043 (or a yet-to-be-tagged new glib release) is merged & backported.
