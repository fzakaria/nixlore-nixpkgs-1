From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/eval: add markdown of added, removed and changed
Date: Sun, 01 Dec 2024 10:39:12 +0000
Message-ID: <360339.c2509680321@nixpkgs.nixlore.dev>
In-Reply-To: <360339@nixpkgs.nixlore.dev>
References: <360339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360339#issuecomment-2509680321
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azuwis I took the idea of adding numbers to each section, but also added a truncate function as step summaries have a 1MB size limit. Because of the size limitation, I would for now not include other section and just stick to `added/removed/changed`.
