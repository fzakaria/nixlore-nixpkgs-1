From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jotta-cli
Date: Sat, 08 Mar 2025 13:04:59 +0000
Message-ID: <388188.c2708271422@nixpkgs.nixlore.dev>
In-Reply-To: <388188@nixpkgs.nixlore.dev>
References: <388188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388188#issuecomment-2708271422
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Try removing the two `patchelf` calls in the `postFixup` step. I'll update the upstream package ASAP.
