From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Tue, 24 Jun 2025 23:44:41 +0000
Message-ID: <313013.c3002173575@nixpkgs.nixlore.dev>
In-Reply-To: <313013@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#issuecomment-3002173575
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, yeah running it without Mangohud worked. I have it installed globally (and it wasn't an issue before? weird.) so for anyone else `MANGOHUD=0` if that's you too.


Edit: I'm going to guess it's a library mismatch between upstream and the branch this is on making MangoHud specifically upset. :+1:
