From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] osu-lazer{,-bin}: 2024.1009.1 -> 2024.1115.3
Date: Fri, 15 Nov 2024 14:57:45 +0000
Message-ID: <356157.c2479079556@nixpkgs.nixlore.dev>
In-Reply-To: <356157@nixpkgs.nixlore.dev>
References: <356157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356157#issuecomment-2479079556
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did successfully built osu-lazer-bin before opening this PR, perhaps upstream removed the AppImage?

Yes, I just found out they removed it like an hour ago (partly) due to Velopack issues, but it shouldn't affect us as we disabled auto updates: https://discord.com/channels/188630481301012481/188630652340404224/1306977967444070500

Even after they release it, I think we should wait a few hours before merging in case they take it down again (for the last release that happened 3 times)
