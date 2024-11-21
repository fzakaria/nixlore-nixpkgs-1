From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: always wrap with wrapGAppsHook3
Date: Thu, 21 Nov 2024 20:41:49 +0000
Message-ID: <357973.c2492283978@nixpkgs.nixlore.dev>
In-Reply-To: <357973@nixpkgs.nixlore.dev>
References: <357973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357973#issuecomment-2492283978
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I meant something like patching Glib or whichever library to have a default schema path, not a global install by the user or NixOS.

Ah, that sounds good! CC @jtojnar @bobby285271 for inputs.

> And I've personally had to file several, maybe the situation is better these days, but it seems there's always One More. Do you have a link to that refactoring?

I'm referring to telegram-desktop refactoring: https://github.com/NixOS/nixpkgs/pull/353524
