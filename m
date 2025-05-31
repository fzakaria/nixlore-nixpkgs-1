From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librewolf-unwrapped: 139.0-1 -> 139.0.1-1; add owners
Date: Sat, 31 May 2025 16:26:09 +0000
Message-ID: <412343.c2925405303@nixpkgs.nixlore.dev>
In-Reply-To: <412343@nixpkgs.nixlore.dev>
References: <412343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412343#issuecomment-2925405303
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/412411 already had the 139.0.1-1 update, i am surprised this just now pinged me. Failing CI checks making the bot not auto-ping? Maybe?

Sorry, didn't see this PR - i looked when i started the update and opened after my local build succeeded,, you probably got unlucky and opened in the window in which i was waiting for the build...

You can drop 606afc277267ec9b4b926bec6ca1c8d04fb7c6d2, or you keep it and let git figure it out (duplicated patch will be ignored).

I am not sure why we'd need owners check if we have maintainers check, but then again i didn't see your PR so maybe it makes sense after all!
