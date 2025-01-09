From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/public-inbox: enable and test confinement
Date: Thu, 09 Jan 2025 18:50:08 +0000
Message-ID: <311181.c2581029383@nixpkgs.nixlore.dev>
In-Reply-To: <311181@nixpkgs.nixlore.dev>
References: <311181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311181#issuecomment-2581029383
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So #308740 was merged with a failing test, and now there is no trace of this unless diving into hydra logs? That's quite unfortunate.

Yeah.  OfBorg has never known how to test changes to NixOS modules to my knowledge, so reviewers have to remember to tell it to.

> This PR configures `gitolite` in the test to avoid this error.

Great! That's not at all obvious from the commits though.  Could the test be fixed first, in its own commit (ideally its own PR)?  That way it's easier to understand what's happened, and also to avoid breaking the test again if e.g. the rest of this needs to be reverted.
