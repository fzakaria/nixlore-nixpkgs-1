From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP x64 darwin default to sdk 11
Date: Tue, 02 Jul 2024 21:29:24 +0000
Message-ID: <323679.c2204481002@nixpkgs.nixlore.dev>
In-Reply-To: <323679@nixpkgs.nixlore.dev>
References: <323679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323679#issuecomment-2204481002
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am unable to re-open this PR so i created a new one: https://github.com/NixOS/nixpkgs/pull/324155 
i was able to drop the change to `cc-wrapper` by using an unwrapped clang in the xnu header build. also, i left out the change to `lib/systems/default.nix` which changes the default sdk to "11.0" for x64 darwin to hopefully ease this process a little and just get the code ready for the change without actually making the change.
