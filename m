From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/parsedmarc: Fix default of smtp.to
Date: Mon, 19 Feb 2024 17:24:28 +0000
Message-ID: <279068.c1952919371@nixpkgs.nixlore.dev>
In-Reply-To: <279068@nixpkgs.nixlore.dev>
References: <279068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279068#issuecomment-1952919371
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the default config work, but doesn't fix the bug, which is in the `apply`. I have a fix here: #285840. Currently baked into a different commit, but I'll split it out.
