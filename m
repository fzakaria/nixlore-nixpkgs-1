From: "r6t" <r6t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cht-sh: add fish shell support with completions
Date: Sat, 28 Dec 2024 19:36:31 +0000
Message-ID: <368406.c2564414683@nixpkgs.nixlore.dev>
In-Reply-To: <368406@nixpkgs.nixlore.dev>
References: <368406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368406#issuecomment-2564414683
X-GitHub-Login: r6t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original fish.txt from the upstream source is now used without modification - it declares a function called "cheat.sh". I've created a separate cht.sh completion file that wraps cheat.sh so that both the native function name and the binary name here are valid. Hopefully this is the right path!
