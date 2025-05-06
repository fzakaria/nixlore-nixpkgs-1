From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ssh: disable `authorizedKeysInHomedir` by default (v2)
Date: Tue, 06 May 2025 16:14:47 +0000
Message-ID: <350097.c2855168550@nixpkgs.nixlore.dev>
In-Reply-To: <350097@nixpkgs.nixlore.dev>
References: <350097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350097#issuecomment-2855168550
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do agree with @ElvishJerricco's reasoning above, but just to add to this point:

> From that point of view, it is surprising for users that SSH's authorized keys are the union of declaratively and mutably managed entries, and that panned out for the few users I was able to ask.

I don't see why it would. We have mutableUsers on by default, so users are the union of declarative and mutable entries just as there SSH keys are, no?
