From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] osu-lazer{,-bin}: 2024.906.2 -> 2024.1009.1, refactor
Date: Thu, 10 Oct 2024 05:29:29 +0000
Message-ID: <347450.c2404061291@nixpkgs.nixlore.dev>
In-Reply-To: <347450@nixpkgs.nixlore.dev>
References: <347450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347450#issuecomment-2404061291
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> did `https://github.com/ppy/osu/releases/download/2024.1009.1/osu.AppImage` get changed? i'm getting hash mismatch, which is `sha256-PAbLw/IVJHe/y7YSyrTK9wJVcN3VIZYhrgDoHzYtjS8=` instead of `sha256-G7+Mr0Zd/p8XUVU5aG7KywvLD2hz2N37kEbm5rlghEw=`
> 
> edit: asked on discord, looks like republish

@ilsubyeega interesting, yesterday they made a 2024.1009.0 which had critical bugs, so they pulled it and made a new release, 2024.1009.1. I'm not aware of pulling this one too and re-releasing it with the same version, but if that's the case I'll update it in a few hours (if it's not fixed already).
