From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: code-cursor: cannot run with wayland
Date: Mon, 02 Jun 2025 06:07:24 +0000
Message-ID: <413129.c2928959394@nixpkgs.nixlore.dev>
In-Reply-To: <413129@nixpkgs.nixlore.dev>
References: <413129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413129#issuecomment-2928959394
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched to CSM via BIOS and deleted the secure boot keys.
Then I booted the system and applied the latest updates.
When I rebooted the problem was solved.
I did not change anything in my configuration.
I don't know if the problem was solved by the update or by these changes I made in the BIOS.

If anyone has a similar problem, they can try these.
