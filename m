From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux-which-key: Doesn't work without "xdg-enable" config set
Date: Sat, 25 Jan 2025 23:52:21 +0000
Message-ID: <376560.c2614139648@nixpkgs.nixlore.dev>
In-Reply-To: <376560@nixpkgs.nixlore.dev>
References: <376560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376560#issuecomment-2614139648
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Herschenglime Hey, there's been some discussion regarding this issue (See https://github.com/alexwforsythe/tmux-which-key/issues/15). Sadly, with the way this plugin works it requires using a home-manager module since its build script doesn't work outside the nix store, even with the xdg-enable option (permission error shenanigans). 😬

Had been trying to figure out a better solution for the issue while I was packaging the plugin but didn't find any solutions at time.

Quick edit:
I have a [working concept for a home-manager module](https://github.com/NovaViper/NixConfig/blob/d8f7ada95aa480076e7b2886a2098edf70c59559/modules/upstream/home-manager/tmux-which-key.nix) based on the work that @higherorderfunctor started.
