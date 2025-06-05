From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] better-control: 6.11.9 -> 6.12.1
Date: Thu, 05 Jun 2025 02:48:32 +0000
Message-ID: <413484.c2942575222@nixpkgs.nixlore.dev>
In-Reply-To: <413484@nixpkgs.nixlore.dev>
References: <413484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413484#issuecomment-2942575222
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a regression https://github.com/better-ecosystem/better-control/issues/143 but we have already updated to the version with the issue. We have nothing to do about it.

Also `libpulseaudio` is incorrect. Its `out` doesn't include `pactl`. We should replace it with `pulseaudio` here
