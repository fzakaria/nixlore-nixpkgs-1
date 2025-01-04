From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [staging] merge from staging-next
Date: Sat, 04 Jan 2025 01:00:20 +0000
Message-ID: <370761.c2569975058@nixpkgs.nixlore.dev>
In-Reply-To: <370761@nixpkgs.nixlore.dev>
References: <370761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370761#issuecomment-2569975058
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think people usually just do the very basic `git switch staging && git merge staging-next`. I do `jj new staging staging-next` (and then `jj bookmark set staging && jj git push --remote origin` when I’m done resolving conflicts) because I’m Nixpkgs’ resident [Jujutsu](https://github.com/jj-vcs/jj) shill :)
