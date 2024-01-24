From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Moneydance
Date: Wed, 24 Jan 2024 13:55:51 +0000
Message-ID: <277931.c1908172234@nixpkgs.nixlore.dev>
In-Reply-To: <277931@nixpkgs.nixlore.dev>
References: <277931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277931#issuecomment-1908172234
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm new to Nix and NixOS but managed to package [Moneydance for myself](https://github.com/lucasbergman/home-config/commit/578c89ad2e8784965d9fe76ca3229a906061d88a). There are two problems preventing me from upstreaming it to nixpkgs.

1. Moneydance doesn't have stable download URLs AFAICT. I'm going to open a ticket with them to see if they can help me with that.
2. Something about the JRE and JavaFX, explained in my rant in the commit message. That's going to be a bit more complicated. I'm hoping someone on NixOS Discourse will have some pointers.
