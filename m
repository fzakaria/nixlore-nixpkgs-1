From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add `system.build.toplevelFor.<system>`
Date: Wed, 09 Oct 2024 18:24:26 +0000
Message-ID: <347549.c2402997622@nixpkgs.nixlore.dev>
In-Reply-To: <347549@nixpkgs.nixlore.dev>
References: <347549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347549#issuecomment-2402997622
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the use case?

This will be slower than evaluating the correct config right away.

> I'm not sure if there's a list of doubles that NixOS supports

Don't need a list when this is a function instead of an attrset. (Also `nixosSystem` is a function for that matter, combining nicely with the previous point.
