From: "nakoo" <nakoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: waybar
Date: Thu, 26 Sep 2024 13:54:08 +0000
Message-ID: <344630.c2377046500@nixpkgs.nixlore.dev>
In-Reply-To: <344630@nixpkgs.nixlore.dev>
References: <344630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344630#issuecomment-2377046500
X-GitHub-Login: nakoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not able to recreate the failure. Is it failing every time for you? The hydra log says it was canceled not that it failed to build. https://hydra.nixos.org/eval/1809054

Yes, it seems to be more of a Hydra-related hiccup. I retried several times with different machines and commit 7f7842a0997ceaaf7085d84276b068e96d13e1ed, which is currently failing in Hydra, but I couldn’t reproduce the issue on my end too. I’m closing the issue.
