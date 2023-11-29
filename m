From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulloak: init at 0.5.4
Date: Wed, 29 Nov 2023 08:39:00 +0000
Message-ID: <268113.c1831448701@nixpkgs.nixlore.dev>
In-Reply-To: <268113@nixpkgs.nixlore.dev>
References: <268113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268113#issuecomment-1831448701
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the input @drupol . What does `meta.mainProgram` do and why is it needed? What should it contain?

Check in your IDE for the string `mainProgram = "` accross `nixpkgs` repo. You'll find many packages with that attribute in the `meta` section.

Basically, this attributes inform the user of the executable to use when using `${lib.getExe pkgs.bulloak}`.

I also invite you to read this issue: https://github.com/NixOS/nixpkgs/pull/246386
