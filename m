From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny, cinny-desktop: 3.2.0 -> 4.0.3
Date: Tue, 30 Jul 2024 10:45:43 +0000
Message-ID: <329885.c2258048898@nixpkgs.nixlore.dev>
In-Reply-To: <329885@nixpkgs.nixlore.dev>
References: <329885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329885#issuecomment-2258048898
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It now needs custom routing to be setup on server side, see [cinnyapp/cinny@`v4.0.0` (release)](https://github.com/cinnyapp/cinny/releases/tag/v4.0.0)

I got it now, hashRouter needs to be enabled in the desktop app's config.json. I'll open another PR
