From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pyside6: allow optional dependencies for darwin
Date: Mon, 29 Jul 2024 00:13:26 +0000
Message-ID: <329238.c2254720984@nixpkgs.nixlore.dev>
In-Reply-To: <329238@nixpkgs.nixlore.dev>
References: <329238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329238#issuecomment-2254720984
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> remove the optional module Designer from the darwin python bindings, since it causes linker failures.

What are these linker failures? The linker was just upgraded in master, so it’s possible the issue may have been resolved.
