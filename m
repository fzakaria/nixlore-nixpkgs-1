From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] signal-desktop-bin(x86_64-linux; aarch64-linux; darwin): 7.47.0 -> 7.52.0; signal-desktop-bin: replace apple emoji sheets
Date: Tue, 22 Apr 2025 21:46:38 +0000
Message-ID: <400945.c2822552667@nixpkgs.nixlore.dev>
In-Reply-To: <400945@nixpkgs.nixlore.dev>
References: <400945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400945#issuecomment-2822552667
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! `copy-noto-emoji.py` could probably be simplified to only produce the Jumbomoji paths as a result?

It might be good to have an explicit check for the version of the emoji set being used so that we don’t forget to update the Noto one.
