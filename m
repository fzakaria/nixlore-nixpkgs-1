From: "gilest" <gilest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plexamp: fails to launch (wayland, nvidia)
Date: Mon, 11 Aug 2025 23:07:56 +0000
Message-ID: <400425.c3177147981@nixpkgs.nixlore.dev>
In-Reply-To: <400425@nixpkgs.nixlore.dev>
References: <400425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400425#issuecomment-3177147981
X-GitHub-Login: gilest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this disable for you? Maybe my method is flawed?

No, you're right.

I tried to repro with and without `NIXOS_OZONE_WL` and `plexamp` launches successfully in both cases now.

It seems that has been resolved sometime since `nixos-unstable` `2025-06-27` 

Apologies - my system was pinned to an older version due to follows, which I wasn't fully aware of 😅
