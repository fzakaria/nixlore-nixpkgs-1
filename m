From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Sun, 10 Nov 2024 07:48:46 +0000
Message-ID: <350645.c2466626958@nixpkgs.nixlore.dev>
In-Reply-To: <350645@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#issuecomment-2466626958
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i personally still don't like the idea of switching package managers and maintaining an entirely different lockfile in-tree. this unnecessarily increases maintenance burden and i doubt r-ryantm knows how to update this automatically. please correct me if i am wrong.
> 
> otherwise, looks okay. remember to add a release note.

r-ryantm definitely can't update this without an update script. however, the linked upstream pr in one of my comments should help resolve the issue of needing to switch from pnpm(though that still needs to be fully tested once upstream releases a new version of the pds)
