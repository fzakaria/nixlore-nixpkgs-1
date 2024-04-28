From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.memo: init at 0-unstable-2023-10-31
Date: Sun, 28 Apr 2024 22:03:59 +0000
Message-ID: <288105.c2081671044@nixpkgs.nixlore.dev>
In-Reply-To: <288105@nixpkgs.nixlore.dev>
References: <288105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288105#issuecomment-2081671044
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged & tested in my config repo, works fine.
The script shouldn't write its data to `~/.config`, but that's an upstream bug and I opened [an issue](https://github.com/po5/memo/issues/35) there.
