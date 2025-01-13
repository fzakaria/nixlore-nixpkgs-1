From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-wallpapers: 1.0.0-alpha.4 -> 1.0.0-alpha.5 (no-op)
Date: Mon, 13 Jan 2025 14:32:11 +0000
Message-ID: <373267.c2587263269@nixpkgs.nixlore.dev>
In-Reply-To: <373267@nixpkgs.nixlore.dev>
References: <373267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373267#issuecomment-2587263269
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, how is this supposed to work? You're changing a tag without changing its hash?

No, it's creating a new tag pointing to the same commit, not modifying the existing one.
