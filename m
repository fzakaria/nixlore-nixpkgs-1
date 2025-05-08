From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetFixupHook: fix runtimeDeps on darwin
Date: Thu, 08 May 2025 18:53:49 +0000
Message-ID: <405280.c2863989389@nixpkgs.nixlore.dev>
In-Reply-To: <405280@nixpkgs.nixlore.dev>
References: <405280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405280#issuecomment-2863989389
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we shouldn't need portable shell scripts when we know what platform we're targeting.

Okay, I can agree with that.

Is 307439775f3d1cf95e6da63ee1f511073d5405ce what you meant? I don't see how it helps with rebuilds though.
