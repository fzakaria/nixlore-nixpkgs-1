From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: init at 0.5.10
Date: Tue, 15 Jul 2025 19:16:22 +0000
Message-ID: <415884.c3075164543@nixpkgs.nixlore.dev>
In-Reply-To: <415884@nixpkgs.nixlore.dev>
References: <415884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415884#issuecomment-3075164543
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without a config it'll display the "flathub" tab by default, and show a placeholder like "there's nothing here" in the curated section. So it doesn't matter if we supply one. I am still having issues with the flathub tab however, even though the search function works fine. Updating to 0.2.3, if the issue persists I'll contact upstream.
