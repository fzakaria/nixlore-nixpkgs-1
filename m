From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-meta: add defaults for messenger
Date: Tue, 16 Jul 2024 18:56:43 +0000
Message-ID: <307803.r2181063538@nixpkgs.nixlore.dev>
In-Reply-To: <307803@nixpkgs.nixlore.dev>
References: <307803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307803#pullrequestreview-2181063538
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The idea behind exposing `facebook` and `instagram` by default was that people are not so unlikely to use the bot for both `facebook`, and `instagram`. Whereas I imagined it's unlikely people would use both `facebook` and `messenger`. The idea was for people that want to use the type `messenger` to use `facebook` instance, but change the type of it in the configuration of the bot.

Have you considered it? Is your use case to use both `facebook` and `instagram` at the same time? Or do you know of people with such use case? Am I missing something?
