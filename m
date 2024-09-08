From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake: 1.16 -> 1.18.1
Date: Sun, 08 Sep 2024 05:38:01 +0000
Message-ID: <340373.c2336555095@nixpkgs.nixlore.dev>
In-Reply-To: <340373@nixpkgs.nixlore.dev>
References: <340373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340373#issuecomment-2336555095
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks at least `gnutls`:
 > /build/gnutls-3.8.6/build-aux/missing: line 81: automake-1.16: command not found

Switching to draft.
