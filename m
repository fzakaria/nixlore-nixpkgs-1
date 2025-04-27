From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.bitbake-vim: disable auto-updates
Date: Sun, 27 Apr 2025 15:30:31 +0000
Message-ID: <402280.c2833513678@nixpkgs.nixlore.dev>
In-Reply-To: <402280@nixpkgs.nixlore.dev>
References: <402280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402280#issuecomment-2833513678
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You forgot to remove `passthru.updateScript`
