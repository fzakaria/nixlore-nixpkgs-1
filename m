From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: add missing deps for update-smart-drivedb
Date: Wed, 10 Jan 2024 15:04:30 +0000
Message-ID: <279178.r1813438679@nixpkgs.nixlore.dev>
In-Reply-To: <279178@nixpkgs.nixlore.dev>
References: <279178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279178#pullrequestreview-1813438679
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to #256144. The script is trying to write to the read-only nix store, which will never work.
It either needs to be removed (the other PR) or patched if it is useful even when it is unable to write to that particular path.
