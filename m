From: "GameDungeon" <GameDungeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4: add godot_4-mono
Date: Tue, 05 Nov 2024 13:08:20 +0000
Message-ID: <353242.c2457123033@nixpkgs.nixlore.dev>
In-Reply-To: <353242@nixpkgs.nixlore.dev>
References: <353242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353242#issuecomment-2457123033
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've profiled mono builds with the external profilers before. You are meant to use the built in profiler for GDScript, but that profiler does not work on mono. When you use the cpp profiler it needs symbols to display function names. I am fine with moving this to a separate issue though.
