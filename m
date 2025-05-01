From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-fonts: add with warning alias mplus for m+
Date: Thu, 01 May 2025 15:35:45 +0000
Message-ID: <403294.c2845083947@nixpkgs.nixlore.dev>
In-Reply-To: <403294@nixpkgs.nixlore.dev>
References: <403294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403294#issuecomment-2845083947
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that, when it comes to these fonts, they shouldn't automatically get moved around just because homebrew did so. This breaks configurations every time such a rename as this happens. Quick idea: could the update script be changed so that aliases get created when the upstream `fonts.json` breaks the existing namings, or something similar? This way these confusions and/or bug reports don't really happen anymore.
