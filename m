From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect_2: init at 2.3.9
Date: Tue, 29 Oct 2024 02:27:59 +0000
Message-ID: <350777.c2443037340@nixpkgs.nixlore.dev>
In-Reply-To: <350777@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777#issuecomment-2443037340
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can make a PR for this. Omitting the GUI was very intentional when I worked on #316526. I rather not have multiple gpl-only packages, and I don't want `gpservice` for CLI-only use.
