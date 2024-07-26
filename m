From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: customComponents must use buildHomeAssistantComponent
Date: Fri, 26 Jul 2024 13:53:52 +0000
Message-ID: <330152.c2252823044@nixpkgs.nixlore.dev>
In-Reply-To: <330152@nixpkgs.nixlore.dev>
References: <330152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330152#issuecomment-2252823044
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, some passthru key in buildHomeAssistantComponent is what I imagined.

I'll implement that. But does buildHomeAssistantComponent check if there's at least one manifest.json?
