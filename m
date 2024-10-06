From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: 1.9.1 -> 2.0.0
Date: Sun, 06 Oct 2024 14:11:56 +0000
Message-ID: <343413.c2395455571@nixpkgs.nixlore.dev>
In-Reply-To: <343413@nixpkgs.nixlore.dev>
References: <343413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343413#issuecomment-2395455571
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright. Hopefully they can put out a build that uses a version of OpenJDK that gets security updates soon, but I’ve pushed the OpenJDK 23 changes and a pin of `sparrow` to JDK 23 to my fork for testing. I’m checking the build now, but can you try `nix build github:emilazy/nixpkgs/push-uwxvkporsurk#sparrow` and see if it works at runtime?
