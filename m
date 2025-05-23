From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akkoma-admin-fe: Fix build for x86_64-darwin
Date: Fri, 23 May 2025 03:18:40 +0000
Message-ID: <408346.c2903130952@nixpkgs.nixlore.dev>
In-Reply-To: <408346@nixpkgs.nixlore.dev>
References: <408346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408346#issuecomment-2903130952
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it perhaps make sense to specify `meta.platforms` so that it is built by Hydra?

It is already built by hydra? But would be good to add `platforms` anyways. Not blocking this one
