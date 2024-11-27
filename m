From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use `desktopToDarwinBundle` with `libicns`
Date: Wed, 27 Nov 2024 02:30:16 +0000
Message-ID: <358719.c2502546358@nixpkgs.nixlore.dev>
In-Reply-To: <358719@nixpkgs.nixlore.dev>
References: <358719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358719#issuecomment-2502546358
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured out it's not, it's just because `libicns` also provides `icnsutil` which is actually a different command
