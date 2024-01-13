From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GNOME updates 2024-01-09
Date: Sat, 13 Jan 2024 14:31:29 +0000
Message-ID: <279843.c1890474001@nixpkgs.nixlore.dev>
In-Reply-To: <279843@nixpkgs.nixlore.dev>
References: <279843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279843#issuecomment-1890474001
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might want to disable `doCheck` for `folks` again, I'm getting timeouts under busier circumstances than when just building this PR. That, or increasing the timeout multiplier more, I guess?
