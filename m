From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libui: use `g_strcasecmp` instead of `strcasecmp`
Date: Thu, 30 Jan 2025 21:54:23 +0000
Message-ID: <375584.r2585137823@nixpkgs.nixlore.dev>
In-Reply-To: <375584@nixpkgs.nixlore.dev>
References: <375584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375584#pullrequestreview-2585137823
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Makes sense, given that the program already uses a lot of glib functions.

Reviewed-by: FliegendeWurst <FliegendeWurst@users.noreply.github.com>
