From: "DrTeagle" <DrTeagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: basedmypy: hangs on build
Date: Sat, 26 Apr 2025 12:02:10 +0000
Message-ID: <401867.c2832065262@nixpkgs.nixlore.dev>
In-Reply-To: <401867@nixpkgs.nixlore.dev>
References: <401867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401867#issuecomment-2832065262
X-GitHub-Login: DrTeagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it makes more sense now that I realized you continously build through hydra, so it makes sense to group em together,and I am no FOSS expert so this was probably already considered; why not just have a fuckton of tags , and build on those? or is there a way to reexpand commit history once it has been squashed
