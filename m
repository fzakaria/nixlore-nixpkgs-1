From: "loganstundal" <loganstundal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden-desktop
Date: Tue, 15 Oct 2024 23:48:48 +0000
Message-ID: <348920.c2415355763@nixpkgs.nixlore.dev>
In-Reply-To: <348920@nixpkgs.nixlore.dev>
References: <348920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348920#issuecomment-2415355763
X-GitHub-Login: loganstundal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue. Using an overlay to roll back to 2024.8.2 did not resolve it due to the same `environment: line 7: prependToVar: command not found` not found issue.
