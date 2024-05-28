From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug on floorp browser (workspaces and keyboard shortcuts)
Date: Tue, 28 May 2024 01:23:37 +0000
Message-ID: <312383.c2134199308@nixpkgs.nixlore.dev>
In-Reply-To: <312383@nixpkgs.nixlore.dev>
References: <312383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312383#issuecomment-2134199308
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The repo is not "open-source" as defined by GNU

A little push back on this. GNU doesn't recognize the term "open-source" to describe what they consider free software. Floorp is unfree software when it is compiled with `floorp-private-components` because one is prohibited from redistributing the software unless they follow the additional license restrictions of Floorp and their company (Unless your name is Mozilla)

The apparent main developer behind Floorp (Surapuyousei) has tried to mislead its users into thinking that Floorp is free software when it is actually not and has used their non-native English and machine translation as an excuse for miscommunication [1]. 

From the project's homepage: https://floorp.app/en/
> The source code for Floorp is mostly public, allowing anyone to view it and contribute to Floorp. Not only is the browser itself open to the public, but the build environment is also open source.

This could easily fool unsuspecting users into believing the project is FOSS. Placing a limit on commercial use is an attack on a basic software freedom of being able to redistribute software without restrictions. Open source does not include the power to set arbitrary privileges to certain groups but not others. 

Floorp is not "potentially unfree", it *is* unfree software when compiled with these components. The maintainers and team behind Floorp want to capitalize on the open source branding but also want undue control of how their software is distributed. It's amusing considering they only exist because of Mozilla's commitment to software freedom. 

- 1: https://blog.ablaze.one/4125/2024-03-11/
