From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-cxx: init at 2.6.1
Date: Tue, 23 Dec 2025 10:05:56 +0000
Message-ID: <417589.c3686032153@nixpkgs.nixlore.dev>
In-Reply-To: <417589@nixpkgs.nixlore.dev>
References: <417589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417589#issuecomment-3686032153
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Aleksanaa, is it a requirement that some application package upstream uses a library for it to be upstreamed? I use it a lot in nix flakes for builds and dev-shells

Mostly yes

> Library packages should have at least one dependent. If possible, that dependent should be packaged in the same PR the library is added in, as a sanity check. If it is not possible to package the dependent, a minimal test program should be added to passthru.tests.

https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package
