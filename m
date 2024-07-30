From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Tue, 30 Jul 2024 06:51:32 +0000
Message-ID: <330917.c2257598624@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2257598624
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the `updateScript` is the better way to go, at least that way the patches _should_ apply cleanly
