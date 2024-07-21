From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3: fix build on staging-next
Date: Sun, 21 Jul 2024 04:27:11 +0000
Message-ID: <328799.c2241459475@nixpkgs.nixlore.dev>
In-Reply-To: <328799@nixpkgs.nixlore.dev>
References: <328799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328799#issuecomment-2241459475
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears the patch was merged upstream and is present in 3.13 b4. I added a commit to limit the patch to 3.12, though I think it’ll also eventually show up in 3.12 and can be dropped completely when it does.
