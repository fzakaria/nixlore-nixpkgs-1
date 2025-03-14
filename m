From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pocket-id: init, pocket-id: init at 0.45.0
Date: Fri, 14 Mar 2025 13:26:40 +0000
Message-ID: <381867.r2685524897@nixpkgs.nixlore.dev>
In-Reply-To: <381867@nixpkgs.nixlore.dev>
References: <381867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381867#pullrequestreview-2685524897
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! I'd like to give this a try at some point but might not find the time for a while. I gave it a quick glance over and it generally looks good.

The systemd units could probably be hardened a bit. Is there anything about pocket-id that would prevent some of the usual settings like `PrivateTmp`?
