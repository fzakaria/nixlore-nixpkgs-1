From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: drop scripted initrd networking
Date: Wed, 07 Feb 2024 19:04:29 +0000
Message-ID: <287043.c1932689195@nixpkgs.nixlore.dev>
In-Reply-To: <287043@nixpkgs.nixlore.dev>
References: <287043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287043#issuecomment-1932689195
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would break my current server setup. Is there a viable replacement already? You mention that the alternative is still being worked on, I'd prefer if existing options are not broken until another way is stabilized.

You can already use systemd stage 1, what is preventing you from doing so?
