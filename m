From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab: race condition of restarting coupled DB services ends up in gitlab being inactive
Date: Mon, 05 Feb 2024 17:29:07 +0000
Message-ID: <286530.c1927532649@nixpkgs.nixlore.dev>
In-Reply-To: <286530@nixpkgs.nixlore.dev>
References: <286530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286530#issuecomment-1927532649
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my proposal on reducing the coupling between DBs and the rest of gitlab, currently with failing tests unfortunately: 286532
