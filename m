From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Mon, 11 Nov 2024 13:27:08 +0000
Message-ID: <306767.c2468179940@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2468179940
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that, as mentioned, we don't need to purge all of them, only the ones where a blatant copyright violation is likely.

For the record, I just want to reiterate that sharing MIT-licensed build scripts (moreover without any links to the ROM) is certainly not "blatant copyright violation". And there is currently 0 historical events suggesting they might be.

Certainly gray area, but it's only speculation to affirm something stronger.

> Most emulators I know do not fall into that category such as Dolphin or Mupen.

I'm sorry to get a little argumentative here, but I really don't get this argument when in fact history says it's **by far** the emulators that got attacked over the years.

I mean yuzu and ryujinx (which is still in Nixpkgs, built and distributed as a binary) but also dolphin, and basically all the other nintendo emulators. Sony also attacked PS1, PS2 and PS3 emulators, also distributed by Nixpkgs.

Speaking of the decompiled games, Nintendo DCMA'd many website distributing ready-to-play binaries of SM64 that were bundling the ROM, but AFAIK they didn't attack the original project. SM64's decompilation is still on GitHub, in contrast to yuzu and ryujinx.
That says a lot about which type of project is currently more dangerous in practice.

> I was thinking something on the line of `nixpkgs-illegal` but thought that it was perhaps too on the nose :^

I know it's a joke, but as far as I know, only Nixpkgs actually distributes things that are known to be illegal (allowing use of illegal radio freqs which is a serious crime is almost all countries on earth, and violating patent law in the USA, which hosts GitHub...)

The goal of `nixpkgs-dangerous` would only be to host things that are neither known with certainty to be legal nor illegal, like emulation and build scripts for decompiled games. Of course, it wouldn't contain or link to things that are known to be illegal like ROMs, so "nixpkgs-illegal" wouldn't describe this project.

The main idea would be to remove the burden of legal uncertainty surrounding those project from the official Nixpkgs. 

EDIT: a more appropriate name would be `nixpkgs-gray-area` !

EDIT2: As I saw in the matrix conversation, even the use of `patchelf` on proprietary binaries is probably illegal, so lot's of things in Nixpkgs are gray area at a minimum :)  But to be honest, it seems really fine to me. Any project, big and inovative enough, contains parts that are gray area, cf. AI and big tech in general.
