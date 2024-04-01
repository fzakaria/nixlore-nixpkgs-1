From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: Fix GameMode not being detected
Date: Mon, 01 Apr 2024 13:58:46 +0000
Message-ID: <299304.c2029802330@nixpkgs.nixlore.dev>
In-Reply-To: <299304@nixpkgs.nixlore.dev>
References: <299304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299304#issuecomment-2029802330
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been thinking about this, and I can't really see a way to avoid someone enabling GameMode within XIVLauncher without it being enabled system-wide.

- If we move XIVLauncher to a module, the package override will still exist so this issue could still occur
- We can't check if GameMode is enabled system-wide from within the package (far as I know)
