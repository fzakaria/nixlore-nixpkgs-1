From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: 0.2.0 -> 0.2.1
Date: Thu, 30 May 2024 12:03:17 +0000
Message-ID: <315310.c2139406527@nixpkgs.nixlore.dev>
In-Reply-To: <315310@nixpkgs.nixlore.dev>
References: <315310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315310#issuecomment-2139406527
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My concern with overrides is that only the default flavor and accent(s) will make it to Nixpkgs' binary cache.

That's a good catch. I didn't even think of this. Though the build time is significantly reduced by only building one or two accent's per theme, which might balance this out a bit more.
