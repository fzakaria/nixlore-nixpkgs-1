From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: restore output of static lib
Date: Mon, 10 Feb 2025 07:34:04 +0000
Message-ID: <379188.c2647155956@nixpkgs.nixlore.dev>
In-Reply-To: <379188@nixpkgs.nixlore.dev>
References: <379188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379188#issuecomment-2647155956
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If Racket is all-static build anyway, is there a likely reason for such an override?

Currently, for CS, no. But the flags are intentionally reserved upstream, and toggling them on happens to be the default behavior of stdenv. So I prefer to keep them for minimal inconsistency and for possible future use (including to build BC, where the shared libraries do exist).
