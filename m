From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-combined: re-add ZFS to release-combined
Date: Wed, 25 Oct 2023 20:23:12 +0000
Message-ID: <263159.c1779998016@nixpkgs.nixlore.dev>
In-Reply-To: <263159@nixpkgs.nixlore.dev>
References: <263159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263159#issuecomment-1779998016
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will send cleanups anyway when I have some time

Le mer. 25 oct. 2023, 22:22, Ryan Lahfa ***@***.***> a écrit :

> Yes for sure. Please send it
>
> Le mer. 25 oct. 2023, 21:44, Will Fancher ***@***.***> a
> écrit :
>
>> ***@***.**** commented on this pull request.
>> ------------------------------
>>
>> In nixos/release-combined.nix
>> <https://github.com/NixOS/nixpkgs/pull/263159#discussion_r1372250732>:
>>
>> > @@ -97,6 +97,7 @@ in rec {
>>          (onSystems ["x86_64-linux"] "nixos.tests.installer.simpleUefiSystemdBoot")
>>          (onSystems ["x86_64-linux"] "nixos.tests.installer.simple")
>>          (onSystems ["x86_64-linux"] "nixos.tests.installer.swraid")
>> +        (onSystems ["x86_64-linux"] "nixos.tests.installer.zfsroot")
>>
>> @RaitoBezarius <https://github.com/RaitoBezarius> Seems odd to single
>> out ZFS. We *always* do the useless no-op thing for non-EFI installer
>> tests. I'd rather not hold up this PR based on development goals that need
>> questions to be answered.
>>
>> —
>> Reply to this email directly, view it on GitHub
>> <https://github.com/NixOS/nixpkgs/pull/263159#discussion_r1372250732>,
>> or unsubscribe
>> <https://github.com/notifications/unsubscribe-auth/AACMZRH3O4PSYTHPPDXSL4LYBFTYFAVCNFSM6AAAAAA6N3EIBOVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMYTMOJYGEZTENJUGQ>
>> .
>> You are receiving this because you were mentioned.Message ID:
>> ***@***.***>
>>
>
