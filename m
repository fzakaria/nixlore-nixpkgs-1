From: "GameDungeon" <GameDungeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot: Allow for building games with other dotnet versions
Date: Mon, 07 Jul 2025 21:24:35 +0000
Message-ID: <423252.c3046563803@nixpkgs.nixlore.dev>
In-Reply-To: <423252@nixpkgs.nixlore.dev>
References: <423252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423252#issuecomment-3046563803
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did an override on the godot package. That specific override does not work anymore due to nuget checking the deps against the dotnet version. 

That fix does allow it to build dotnet files. ~~It would be nice if I could do it from an override or something like that instead of having to patch nixpkgs.~~

Edit: Apologies, I misread your comment. Yes that fix should work, at least for my use case.

It seems that godot can't load some of the files that exist in the games repository. I've never seen this issue before. This could be completely unrelated though.
> ERROR: Can't open GDExtension dynamic library: 'res://lib/thrive_extension.gdextension'.

Edit: I can confirm that the above is unrelated to the fix, and is a completely separate issue with the new godot derivation.
