From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] OneAPI Packages
Date: Mon, 02 Mar 2026 13:52:44 +0000
Message-ID: <367722.c3984543564@nixpkgs.nixlore.dev>
In-Reply-To: <367722@nixpkgs.nixlore.dev>
References: <367722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367722#issuecomment-3984543564
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `oneTBB` is actually packaged already, it was just under the name `tbb_2022` [until recently](https://github.com/NixOS/nixpkgs/commit/28afe52ccdec366a1afd6e642ecd24cbb39c9294)

@kilyanni Thanks for the tip! I added it to the list above and linked its `package.nix` file!

> do you need help with testing/building pacakges? how can i contribute, i am running nixos 25.11 and have intel arc B580, i noticed lack of openai support, i was using gentoo before and i have some experience of writing ebuild packages.

@picarica If you are motivated, you can always pick one of the missing packages above and try to package them! Or you can look into #470035 and see if there is help needed :)

I am planing to try things out again, when I have a bit more on my hands!
