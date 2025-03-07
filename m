From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.12 -> 0.5.13
Date: Fri, 07 Mar 2025 22:38:40 +0000
Message-ID: <388065.c2707628482@nixpkgs.nixlore.dev>
In-Reply-To: <388065@nixpkgs.nixlore.dev>
References: <388065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388065#issuecomment-2707628482
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case just use `let buildGoModule = build124GoModule;` somewhere around line 48, so you don't have to edit lines 134 and 136 - the changeset will be smaller.
