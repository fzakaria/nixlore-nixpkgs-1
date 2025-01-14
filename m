From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-settings-daemon: fix cross compilation
Date: Tue, 14 Jan 2025 13:23:30 +0000
Message-ID: <373666.r2549687283@nixpkgs.nixlore.dev>
In-Reply-To: <373666@nixpkgs.nixlore.dev>
References: <373666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373666#pullrequestreview-2549687283
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works for me. No spurious dependency on buildPlatform stuff in the cross build output.

Reviewed-by: FliegendeWurst <FliegendeWurst@users.noreply.github.com>
