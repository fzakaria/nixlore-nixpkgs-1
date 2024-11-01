From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Fri, 01 Nov 2024 08:10:44 +0000
Message-ID: <294504.c2451482522@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2451482522
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kirillrdy Are you on darwin or linux?
> 
> > `__structuredAttrs = true;`
> 
> Once you take this away, some other settings in the derivation will be affected (I can't pinpoint which exactly, will have to test). So this doesn't need to be about structuredAttrs directly, but possibly about something else that is disabled with it.

thanks for quick response,

i am on `x86_64-linux`. Yes  it's  `__structuredAttrs`, not sure what it affects, I've tried removing items from     
```
outputChecks.lib = {
      disallowedReferences = [];
    };
```
but no difference.
