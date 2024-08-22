From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 22 Aug 2024 19:57:31 +0000
Message-ID: <331150.c2305526022@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2305526022
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your support on this @Sewer56 and @GGG-KILLER!

Here's my full [build log](https://github.com/user-attachments/files/16716868/result.log) (includes test runs) and [runtime log](https://github.com/user-attachments/files/16716876/nexusmods.app.main.current.log). Again, no stdout/stderr when running.

In case it's of interest, I also printed the files included in the build's `lib/nexus-0.5.3/`: [ls.txt](https://github.com/user-attachments/files/16716925/ls.txt)


I tried adding ICU to the `nativeBuildInputs` (build-time deps) but didn't notice any difference. `buildDotnetModule` already makes it available at runtime, so not entirely surprised.
