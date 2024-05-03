From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freebsd: Separate package set contents from construction
Date: Fri, 03 May 2024 12:48:27 +0000
Message-ID: <308138.c2092951011@nixpkgs.nixlore.dev>
In-Reply-To: <308138@nixpkgs.nixlore.dev>
References: <308138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308138#issuecomment-2092951011
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but no way to access the non-default one without overriding the entire source derivation or using an entirely separate repository, leading to basically untested code on the nixpkgs side.

I don't understand why we couldn't have an overrideable `freebsd` like I suggested above.  And we can certainly have a test for it!
