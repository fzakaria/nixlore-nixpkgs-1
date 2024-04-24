From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pydantic-yaml-0: 0.11.2 -> 1.3.0
Date: Wed, 24 Apr 2024 08:26:04 +0000
Message-ID: <306472.c2074380013@nixpkgs.nixlore.dev>
In-Reply-To: <306472@nixpkgs.nixlore.dev>
References: <306472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306472#issuecomment-2074380013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, anyone know how to stop these? I thought removing nix-update-script would help?

It has a fallback updater otherwise the wats majority of packages wouldn't be updated.

There is a magic comment you can write to stop the updates.
