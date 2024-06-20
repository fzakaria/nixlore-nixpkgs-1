From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: patch out giflib dependency, format
Date: Thu, 20 Jun 2024 18:16:24 +0000
Message-ID: <319759.c2181269034@nixpkgs.nixlore.dev>
In-Reply-To: <319759@nixpkgs.nixlore.dev>
References: <319759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319759#issuecomment-2181269034
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we need to provide a custom `npmConfigHook` that doesn't call `npm rebuild`, or patch the current hook if that's possible. I'll look further into it later which may be multiple days.

There was a much simpler way to skip building canvas: passing `--ignore-scripts` to `npm rebuild`.

@mattpolzin can you test it on darwin?
