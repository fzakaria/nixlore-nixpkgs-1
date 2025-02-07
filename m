From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Revert "python3Packages.langgraph: 0.2.56 -> 2.0.13"
Date: Fri, 07 Feb 2025 17:14:33 +0000
Message-ID: <379998.c2643524580@nixpkgs.nixlore.dev>
In-Reply-To: <379998@nixpkgs.nixlore.dev>
References: <379998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379998#issuecomment-2643524580
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yikes! #379898 strikes again (but this time, it was nix-update). `skipBulkUpdate` was the right call.
