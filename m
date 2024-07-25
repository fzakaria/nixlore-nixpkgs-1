From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron apps to be built from source
Date: Thu, 25 Jul 2024 04:07:09 +0000
Message-ID: <296939.c2249329856@nixpkgs.nixlore.dev>
In-Reply-To: <296939@nixpkgs.nixlore.dev>
References: <296939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296939#issuecomment-2249329856
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am attempting to build **Logseq** from source, which requires converting ClojureScript to JavaScript first. However, I encountered issues with [clj2nix](https://github.com/hlolli/clj2nix/) due to [hlolli/clj2nix#12](https://github.com/hlolli/clj2nix/issues/12). Additionally, [clj-nix](https://github.com/jlesquembre/clj-nix) is not currently upstreamed (jlesquembre/clj-nix#72). I'm not sure if this is the right place to seek help, but I would greatly appreciate it if anyone could provide a solution or example for creating Clojure applications.
