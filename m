From: "GameDungeon" <GameDungeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4: add godot_4-mono
Date: Tue, 05 Nov 2024 04:00:20 +0000
Message-ID: <353242.c2456182467@nixpkgs.nixlore.dev>
In-Reply-To: <353242@nixpkgs.nixlore.dev>
References: <353242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353242#issuecomment-2456182467
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking on it more, yes it does, but I'm not sure if it actually is any useful with GDScript. The interpreted language probably makes the results pretty weird. External profilers require debug symbols for the output to make any sense, and external profilers are required to profile in mono. It has a built in profiler for GDScript. 

https://docs.godotengine.org/en/stable/contributing/development/debugging/using_cpp_profilers.html
