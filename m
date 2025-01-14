From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce stub-ld build time closure
Date: Tue, 14 Jan 2025 17:07:34 +0000
Message-ID: <373776.c2590590700@nixpkgs.nixlore.dev>
In-Reply-To: <373776@nixpkgs.nixlore.dev>
References: <373776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373776#issuecomment-2590590700
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the kernel (I think it's the kernel? My understanding of the roles in this space is hazy) doesn't support chaining ELF interpreters, from what I could tell. I did test if you could use a dynamic binary pointing at a loader in the store, and it didn't work.
