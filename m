From: "TheRedstoneDEV-DE" <TheRedstoneDEV-DE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: distrho
Date: Fri, 25 Oct 2024 15:28:12 +0000
Message-ID: <348871.c2438124032@nixpkgs.nixlore.dev>
In-Reply-To: <348871@nixpkgs.nixlore.dev>
References: <348871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348871#issuecomment-2438124032
X-GitHub-Login: TheRedstoneDEV-DE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I did manage to successfully build Distrho-Ports manually by setting up a nix-shell environment with all of the dependencies. It wasn't a really problematic issue, just a type mismatch with the new version of the freetype font (library) in the rather old JUCE 5 library, that is used for Distrho-Ports and some other audio plugins. I opened an [issue](https://github.com/DISTRHO/JUCE/issues/24) and a draft [PR](https://github.com/DISTRHO/JUCE/pull/23) at the according repository. 
I hope it gets resolved soon, so we can move on to updating the nixpkg for it.
(I personally moved to stable for now, so I can still use the plugin)
