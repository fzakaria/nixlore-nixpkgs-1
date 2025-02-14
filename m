From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lldb_14
Date: Fri, 14 Feb 2025 06:47:57 +0000
Message-ID: <381880.c2658412892@nixpkgs.nixlore.dev>
In-Reply-To: <381880@nixpkgs.nixlore.dev>
References: <381880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381880#issuecomment-2658412892
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bump build on nixos-unstable was 6h ago.
Be aware where is a *nixpkg*s-unstable and a *nixos*-unstable! 
At least the issue author *should* be using nixos-unstable, as they run nixos.

Yesterday I needed still to Cherry-Pick the fix into my fork (and it was building afterwards). The bump build in hydra was included here (https://hydra.nixos.org/build/289445832) but eval had fails, so it did not update the channel)
Sincle the latest eval Hydra seems also to be happy with lldb_14 https://hydra.nixos.org/build/289443965 .

So you might want to double check if you had really the commit included, I have doubts about that, as you stated "long time ago" which has been 2h old when you wrote the comment, and that is far from not long time ago for me 🙂
