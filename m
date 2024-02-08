From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pywalfox-native: fixup manifest installation
Date: Thu, 08 Feb 2024 18:30:34 +0000
Message-ID: <282408.c1934710722@nixpkgs.nixlore.dev>
In-Reply-To: <282408@nixpkgs.nixlore.dev>
References: <282408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282408#issuecomment-1934710722
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with this PR i can get `pywalfox` commands `install` / `update` / `start` to run without errors.

that said, the browser extension for me still says disconnected, with the fetch button yielding a not connected error.
this PR seems like an improvement, but should it work better than this?

as per the extension's [troubleshooting section](https://github.com/frewacom/pywalfox#troubleshooting), my `~/.cache/wal/colors` exists, the debugging log is empty, and the `pywalfox.json` file is present.

my browser extension uses version 2.0.11.
