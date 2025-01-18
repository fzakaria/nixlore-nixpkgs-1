From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] museum: 0.9.53 -> 0.9.81
Date: Sat, 18 Jan 2025 01:39:40 +0000
Message-ID: <374600.c2599458056@nixpkgs.nixlore.dev>
In-Reply-To: <374600@nixpkgs.nixlore.dev>
References: <374600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374600#issuecomment-2599458056
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinpox I'm sorry. You were right. It was because of the version prefix. It's working for me now:
```
❯ nix-shell maintainers/scripts/update.nix --argstr package museum

Going to be running update for following packages:
 - museum-0.9.81

Press Enter key to continue...

Running update for:
 - museum-0.9.81: UPDATING ...
 - museum-0.9.81: DONE.

Packages updated!
```
