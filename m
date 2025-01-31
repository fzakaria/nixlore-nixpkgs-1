From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ente-auth: 4.2.8 -> 4.3.2
Date: Fri, 31 Jan 2025 14:22:23 +0000
Message-ID: <377430.c2627473622@nixpkgs.nixlore.dev>
In-Reply-To: <377430@nixpkgs.nixlore.dev>
References: <377430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377430#issuecomment-2627473622
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also 4.3.2 is out

Updated, and this PR also made me notice how easy it is to end up with stale FODs in Flutter packages. I now added a `fetch-git-hashes.py` script to the package that automatically takes care of this. As demonstration, I left the update commits as two separate commits. The `ente-auth: 4.3.1 -> 4.3.2` commit was created using nothing but `nix-update -u ente-auth`.
