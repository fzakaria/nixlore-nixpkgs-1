From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi-unwrapped: add vergen environment variables
Date: Sun, 28 Jul 2024 09:07:58 +0000
Message-ID: <330520.c2254405744@nixpkgs.nixlore.dev>
In-Reply-To: <330520@nixpkgs.nixlore.dev>
References: <330520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330520#issuecomment-2254405744
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which update script does this break, exactly?

`passthru.updateScript = nix-update-script { };`
