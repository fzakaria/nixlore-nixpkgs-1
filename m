From: "reivilibre" <reivilibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/coturn: set up sandboxing
Date: Tue, 31 Dec 2024 21:58:36 +0000
Message-ID: <348396.c2566727891@nixpkgs.nixlore.dev>
In-Reply-To: <348396@nixpkgs.nixlore.dev>
References: <348396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348396#issuecomment-2566727891
X-GitHub-Login: reivilibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Did you try coturn after this PR?
Since updating to 24.11 it seems coturn has completely broken on my system. This seems like the only suspicious change since 24.05.
I am still looking into it, but I think this PR also breaks the log output of coturn...
