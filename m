From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.markitdown: init at 0-unstable-2024-12-18
Date: Tue, 17 Dec 2024 17:25:31 +0000
Message-ID: <365681.c2549105517@nixpkgs.nixlore.dev>
In-Reply-To: <365681@nixpkgs.nixlore.dev>
References: <365681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365681#issuecomment-2549105517
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO the things left to be done are
> 
>     * [ ]  Move markitdown to python-modules

It is already in there

>     * [ ]  Make sure that all modules tests are run unless they reach Internet. `pytestCheckHook` is basically universal so unittest based tests would work the same way.

I couldn't get cobble, precisely and funk tests running. Help might be needed, I tested `pytestCheckHook` but that doesn't seem to run them.

edit: I just found out a way to get them running!
