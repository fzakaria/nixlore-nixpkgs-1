From: "jpteb" <jpteb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stlink: patch incorrect calloc argument order
Date: Sat, 28 Dec 2024 19:07:49 +0000
Message-ID: <368703.c2564406596@nixpkgs.nixlore.dev>
In-Reply-To: <368703@nixpkgs.nixlore.dev>
References: <368703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368703#issuecomment-2564406596
X-GitHub-Login: jpteb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think of this solution? It uses their commit and just pulls the file containing the swapped calloc arguments.

I think I like this solution the best.
This is my first time using `fetchpatch`, I didn't know it could do that.
