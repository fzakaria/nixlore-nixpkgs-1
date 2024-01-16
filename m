From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chess-clock: init at 0.6.0
Date: Tue, 16 Jan 2024 16:56:21 +0000
Message-ID: <281340.c1894139861@nixpkgs.nixlore.dev>
In-Reply-To: <281340@nixpkgs.nixlore.dev>
References: <281340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281340#issuecomment-1894139861
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, afaict everything works.

@michaelgrahamevans Could you please update this PR to use the new by-name structure? See https://github.com/NixOS/nixpkgs/blob/c818613d0c826e83153937b93691174f8763979f/pkgs/by-name/README.md

@ofborg build chess-clock
