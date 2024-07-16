From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lua dependencies not seen for vim plugins built with buildNeovimPlugin
Date: Tue, 16 Jul 2024 05:22:42 +0000
Message-ID: <318925.c2230048225@nixpkgs.nixlore.dev>
In-Reply-To: <318925@nixpkgs.nixlore.dev>
References: <318925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318925#issuecomment-2230048225
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that being able to specify required binaries and libraries for plugins in nixpkgs that would then properly be wrapped is very cool, after all I made an entire framework where thats a large part of why it exists, to have it happen automatically would be insanely cool.

But if every single one is also getting added to the packpath that feels a little messy, hence the question, can we use propagatedBuildInputs in those overrides instead for the ones that are not plugins so that they can still be resolved via this mechanism without also ending up in the packDir
