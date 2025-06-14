From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.langgraph*: 250614 update
Date: Sat, 14 Jun 2025 21:45:58 +0000
Message-ID: <416756.c2973259080@nixpkgs.nixlore.dev>
In-Reply-To: <416756@nixpkgs.nixlore.dev>
References: <416756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416756#issuecomment-2973259080
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped back to a draft while I investigate why the same builds are breaking on x86_64-linux

UPDATE: It's `future-1.0.0` breaking for python 3.13, likely via torch, on 25.05.

UPDATE 2: It's also the sqlite changes.
