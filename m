From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: New /boot data format
Date: Mon, 26 Aug 2024 16:06:48 +0000
Message-ID: <337089.c2310560589@nixpkgs.nixlore.dev>
In-Reply-To: <337089@nixpkgs.nixlore.dev>
References: <337089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337089#issuecomment-2310560589
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-boot-builder does use bootspec. I think the difference here is that essentially the bootspec is stateless whereas if I understand correctly this additionnal data would be stateful,
