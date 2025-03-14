From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pocket-id: init, pocket-id: init at 0.45.0
Date: Fri, 14 Mar 2025 21:11:30 +0000
Message-ID: <381867.c2725786091@nixpkgs.nixlore.dev>
In-Reply-To: <381867@nixpkgs.nixlore.dev>
References: <381867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381867#issuecomment-2725786091
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The systemd units could probably be hardened a bit. Is there anything about pocket-id that would prevent some of the usual settings like PrivateTmp?

@ceedubs since I didn't see this for some newer modules, I assumed it was hardened by default, but I after checking it with `systemd-analyze` it's very much not. Thanks for the suggestion, I added pretty much everything that didn't cause errors.
