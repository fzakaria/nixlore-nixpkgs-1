From: "ein-shved" <ein-shved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: make customizable
Date: Sat, 07 Dec 2024 12:13:12 +0000
Message-ID: <347776.c2525091161@nixpkgs.nixlore.dev>
In-Reply-To: <347776@nixpkgs.nixlore.dev>
References: <347776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347776#issuecomment-2525091161
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmickelin Yes, I know about macro problems. When I tested, I forgot about macros and perform tests only for entities, distributed by the addon manager. I've fixed (partly) the issue for preference packs (in upstream too), and missed macros. If you will open an issues here and in freecad repo - it will be great. I will handle this in awhile.
