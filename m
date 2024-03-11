From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] ntfy-sh: 2.8.0 -> 2.9.0
Date: Mon, 11 Mar 2024 07:48:05 +0000
Message-ID: <294836.c1987803598@nixpkgs.nixlore.dev>
In-Reply-To: <294836@nixpkgs.nixlore.dev>
References: <294836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294836#issuecomment-1987803598
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, looks like it needs at least `mkdocs-material-9.4.0`, while 23.11 has `9.3.1`. Unstable is currently at `9.5.13`, which is why it does build there.
