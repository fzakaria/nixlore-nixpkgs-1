From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ollama when specifying acceleration as rocm
Date: Tue, 19 Mar 2024 13:47:12 +0000
Message-ID: <297081.c2007226734@nixpkgs.nixlore.dev>
In-Reply-To: <297081@nixpkgs.nixlore.dev>
References: <297081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297081#issuecomment-2007226734
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, that was simply my guess influenced by a vague error message mentioning rocm 6. I'm now more inclined to believe that the changes to ollama's build script prevented it from properly detecting rocm libraries on nix, though I have very little information to go on at the moment.

I'll try to figure this out, but it will take some time, and I may not find a solution at all. Unfortunately, you'll have to disable gpu support for now (or use an older version of nixpkgs).
