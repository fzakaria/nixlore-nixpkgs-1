From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Tue, 12 Nov 2024 03:17:15 +0000
Message-ID: <306767.c2469509182@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2469509182
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just want to reiterate that sharing MIT-licensed build scripts (moreover without any links to the ROM) is certainly not "blatant copyright violation". And there is currently 0 historical events suggesting they might be.

With the "blatant copyright violation" I meant the software itself, not our build scripts.

We generally don't package things that clearly infringe on copyright. I think most of us agree on that. This PR and what we've been discussing so far goes a bit more into the grey area; requiring more nuance.

> history says it's **by far** the emulators that got attacked over the years.

Attacked yes but rarely with much success AFAIR. Yuzu would be the "greatest success" in this regard that I can think of in recent history but their circumstances were quite a bit different to most other emulators. They did some bad moves that got them caught in the DMCA such as marketing TOTK support before it was possible to acquire legally. (That's explicitly prohibited by the DMCA.) 

> violating patent law in the USA, which hosts GitHub...)

IANAL but I don't see this as a great threat given that we don't distribute patented software in the U.S. I don't see an argument against build package scripts for doing something that is perfectly legal where you are domiciled and where most of your users are.

With patents we also don't have to worry about the DMCA. I personally have never heard of a GH repo being taken down for patent infringement.

> As I saw in the matrix conversation, even the use of `patchelf` on proprietary binaries is probably illegal

IANAL but this isn't as clear as you make it to be. "Infringing" on copyright for the sole purpose for making something compatible with other software is a very different thing to producing a derivative work via decomp. Copyright isn't such a black and white thing.

To give you an idea on how significant such distinctions can be, the DMCA has an explicit exemption to breaking DRM for the purpose of making other software compatible with it:

>> ‘‘(f ) REVERSE ENGINEERING .—(1) Notwithstanding the provi-
>> sions of subsection (a)(1)(A), a person who has lawfully obtained
>> the right to use a copy of a computer program may circumvent
>> a technological measure that effectively controls access to a particu-
>> lar portion of that program ***for the sole purpose of identifying
>> and analyzing those elements of the program that are necessary
>> to achieve interoperability of an independently created computer
>> program with other programs***, and that have not previously been
>> readily available to the person engaging in the circumvention, to
>> the extent any such acts of identification and analysis do not
>> constitute infringement under this title.

(Emphasis mine.)
