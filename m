From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: Fix withSecure regression
Date: Mon, 04 Nov 2024 09:08:22 +0000
Message-ID: <352298.c2454159953@nixpkgs.nixlore.dev>
In-Reply-To: <352298@nixpkgs.nixlore.dev>
References: <352298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352298#issuecomment-2454159953
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nixpkgs-review rev HEAD` after checking this branch out locally, which showed 419 rebuilds.

I definitely remember seeing multiple electron applications, multiple components from KDE's PIM suite and some other *larger* rebuilds. But I don't remember seeing any `haskellPackages.*`.

Edit: I ran this on x86_64-linux

Edit2:

> EDIT: I see ofBorg labels, so... I don't know. Anyway, I expect this isn't too urgent and we move it to staging? (will still reach 24.11)

That should be okay.
