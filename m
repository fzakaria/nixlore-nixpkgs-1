From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gettext: 0.21.1 -> 0.22.4
Date: Fri, 08 Nov 2024 13:54:10 +0000
Message-ID: <279197.c2464824701@nixpkgs.nixlore.dev>
In-Reply-To: <279197@nixpkgs.nixlore.dev>
References: <279197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279197#issuecomment-2464824701
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last attempt to update gettext stalled out due to the needed Darwin changes. Fortunately, https://github.com/NixOS/nixpkgs/pull/346043 should make them all unnecessary. It’s not necessary to propagate frameworks anymore, so no stdenv changes are needed.

The FontForge and clang 18 changes are needed though.
