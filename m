From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Mon, 26 Feb 2024 09:33:37 +0000
Message-ID: <275701.c1963679026@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#issuecomment-1963679026
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose we just need to decide on how to make prefix resolution work on Darwin.
> 
> I fleshed out the patch given above a little in this commit: [3541@c096716](https://github.com/3541/nixpkgs/commit/c096716234c7d83c006045ca1eb92456440d250c), which is one option.
> 
> Alternatively we could keep exploring the launcher-related behavior, although I am skeptical of that working.

Can we document potential issues with this approach and give it a go?
