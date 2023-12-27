From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rspamd-trainer: init; rspamd-trainer: init at unstable-2023-11-27
Date: Wed, 27 Dec 2023 11:30:24 +0000
Message-ID: <261789.c1870217352@nixpkgs.nixlore.dev>
In-Reply-To: <261789@nixpkgs.nixlore.dev>
References: <261789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261789#issuecomment-1870217352
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi, having statedirectory including /log is a little weird.
it would seem that the ideal solution would be somewhat to use statedirectory = "rspamd-trainer" and a separate LogDirectory for the logs.

I understand that working software is better than perfect software, so I'll just leave it here in case you have time for future fixes.
