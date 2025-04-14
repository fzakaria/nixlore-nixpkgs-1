From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/zitadel: buf resiliency & update script
Date: Mon, 14 Apr 2025 12:07:44 +0000
Message-ID: <389737.c2801496030@nixpkgs.nixlore.dev>
In-Reply-To: <389737@nixpkgs.nixlore.dev>
References: <389737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389737#issuecomment-2801496030
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I've been thinking about how to handle NixOS stable, and it [doesn't look like there's a flag](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates) that passes the "branch" the script is acting on, otherwise I would've taken a stab at making it so the package always follows the newest release on *master*, but sticks to the current minor version on the stable branches (if that's even a thing with that slice of update infrastructure, doesn't quite look like it).
