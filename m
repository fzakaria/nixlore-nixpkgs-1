From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: fix darwin to linux cross-compilation
Date: Sat, 12 Oct 2024 01:08:30 +0000
Message-ID: <348010.c2408281501@nixpkgs.nixlore.dev>
In-Reply-To: <348010@nixpkgs.nixlore.dev>
References: <348010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348010#issuecomment-2408281501
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to check: We really want it for the *host* platform here, not the build platform? That’s kinda screwed up.
