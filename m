From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/eval: add markdown of added, removed and changed
Date: Sat, 30 Nov 2024 14:44:58 +0000
Message-ID: <360339.c2508983614@nixpkgs.nixlore.dev>
In-Reply-To: <360339@nixpkgs.nixlore.dev>
References: <360339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360339#issuecomment-2508983614
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update https://github.com/NixOS/nixpkgs/pull/360339#discussion_r1864254042:

- Use `to_entries`, less repetition
- Include both `attrdiff` and `rebuildsByKernel`
- Use nested list
 
See if you like it or not :D
