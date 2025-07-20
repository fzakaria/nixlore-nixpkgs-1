From: "lukasaa050" <lukasaa050@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/etc-overlay: broken with Linux 6.15 on bcachefs systems
Date: Sun, 20 Jul 2025 17:35:35 +0000
Message-ID: <411910.c3094667316@nixpkgs.nixlore.dev>
In-Reply-To: <411910@nixpkgs.nixlore.dev>
References: <411910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411910#issuecomment-3094667316
X-GitHub-Login: lukasaa050
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bcachefs has a workaround in 6.16-rc6. (https://github.com/koverstreet/bcachefs/commit/94426e4201fbb1c5ea4a697eb62a8b7cd7dfccbf)
