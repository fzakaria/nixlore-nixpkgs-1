From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: Support systemd initrd
Date: Fri, 01 Aug 2025 14:36:15 +0000
Message-ID: <291750.c3144807471@nixpkgs.nixlore.dev>
In-Reply-To: <291750@nixpkgs.nixlore.dev>
References: <291750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291750#issuecomment-3144807471
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I don’t think we should block on something that’s already broken and inherently fragile. We don’t recommend Ventoy anywhere and one of the first Google results for “Ventoy NixOS” is [a Reddit thread](https://www.reddit.com/r/NixOS/comments/1dwojsq/installer_no_work_pls_help/) full of people talking about how Ventoy doesn’t work with NixOS ISOs.
