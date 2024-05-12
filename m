From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwjs, nwjs084: added versioning for the nwjs package
Date: Sun, 12 May 2024 18:11:32 +0000
Message-ID: <310809.c2106333556@nixpkgs.nixlore.dev>
In-Reply-To: <310809@nixpkgs.nixlore.dev>
References: <310809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310809#issuecomment-2106333556
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nwjs doesn't appear to backport chromium fixes like electron, so we'd be on our own trying to maintain something as big as that. nwjs from source would be nice, but just looking at the build instructions these are big projects and who knows if hydra may be able to handle it.

Ideally upstream for these packages should be notified new versions of nwjs don't work anymore. It's probably safer to just mark these as broken or let users override an older version with an overlay at their own risk.
