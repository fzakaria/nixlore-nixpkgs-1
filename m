From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Sat, 08 Mar 2025 12:27:38 +0000
Message-ID: <313013.r2669128242@nixpkgs.nixlore.dev>
In-Reply-To: <313013@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#pullrequestreview-2669128242
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

non-buildable packages are a maintenance headache. if you _have_ to use `requireFile`, there needs to be documentation _somewhere_ for how to obtain the file / realize your derivation. i don't much care if that's in-repo, here on GH, or a link to the wiki: just something i can link people to and say "run these commands to reproduce the derivation".
