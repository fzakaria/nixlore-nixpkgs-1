From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Sat, 08 Mar 2025 10:24:55 +0000
Message-ID: <367433.c2708191181@nixpkgs.nixlore.dev>
In-Reply-To: <367433@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#issuecomment-2708191181
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof... that sounds like an invitation for random build failures whenever one updates their systems.
To be clear: I've seen the missing quotes, but I decided to not start another feedback cycle for that given that (1) it is __guaranteed__ that CREDENTIALS_DIRECTORY exists and (2) the quotes do not improve the error reporting if it it doesn't.

I mean, I'll merge since it doesn't hurt and will fix people's setup with this option, but... I'm not sure if this option is a good idea in the first place.
