From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] SDL2_sound: 2.0.1 -> 2.0.4; modernize
Date: Thu, 26 Jun 2025 17:47:43 +0000
Message-ID: <420257.c3009306055@nixpkgs.nixlore.dev>
In-Reply-To: <420257@nixpkgs.nixlore.dev>
References: <420257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420257#issuecomment-3009306055
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, good catch, I've just noticed that it's listed in deps of `angband` and `narsil` but didn't check if they actually use it. In that case I think it probably makes sense to drop it. The `main` branch has already switched to SDL3 so I guess that future packages, if any, will depend on the next release. No point in keeping a lib that's unlikely to be used.
