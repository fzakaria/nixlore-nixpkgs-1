From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `tcal` (from `gcal` package): `gcal: No such file or directory`
Date: Mon, 22 Jul 2024 00:49:48 +0000
Message-ID: <324609.c2241853441@nixpkgs.nixlore.dev>
In-Reply-To: <324609@nixpkgs.nixlore.dev>
References: <324609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324609#issuecomment-2241853441
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, I was inexact in how I originally described it - I was specifically using it via `nix-shell`. I missed the docs on this originally, but would it be reasonable if I tried to send a PR with a fallback? (i.e. it would respect PATH or GCALPROG first if set, but if not, it'd fall back to the gcal part of the same package)

Yes, you can do a PR.
