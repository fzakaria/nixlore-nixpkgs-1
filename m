From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.18.1 -> 4.20.0
Date: Mon, 06 Jan 2025 12:57:33 +0000
Message-ID: <354695.c2573059660@nixpkgs.nixlore.dev>
In-Reply-To: <354695@nixpkgs.nixlore.dev>
References: <354695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354695#issuecomment-2573059660
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally we'd disable the plugin at runtime instead.

That'd be the best way certainly, but not all users of `rpm` (e.g. `tdnf`) expose such a knob. See some more detailed reasoning in #371387
