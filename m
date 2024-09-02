From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Mon, 02 Sep 2024 20:45:50 +0000
Message-ID: <264126.c2325287608@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2325287608
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's on me for not running the Sage tests before pushing. Based on my correspondence with Parisse, it seems my patches were more of a loose inspiration than anything else (let's just hope it works when Giac gets bumped in the future). I'm running a full build currently and I'll let you know if I encounter any issues with the Sage test suite; if not, this should be good to go.
