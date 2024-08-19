From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beidconnect: init at 2.10
Date: Mon, 19 Aug 2024 13:25:06 +0000
Message-ID: <335607.r2245544135@nixpkgs.nixlore.dev>
In-Reply-To: <335607@nixpkgs.nixlore.dev>
References: <335607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335607#pullrequestreview-2245544135
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good to me, thanks! Please set `platforms = lib.platforms.linux;` in `meta` as this does not build on macOS, and I’ll merge.
