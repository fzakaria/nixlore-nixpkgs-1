From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use zstd for linux kernel modules
Date: Sun, 07 Apr 2024 09:41:04 +0000
Message-ID: <301536.c2041392768@nixpkgs.nixlore.dev>
In-Reply-To: <301536@nixpkgs.nixlore.dev>
References: <301536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301536#issuecomment-2041392768
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened https://github.com/NixOS/nixpkgs/pull/302300 now.
Your PR breaks at least 5.10 since the module-loading stuff was introduced in 5.13.
Also, the issue suggested to add enable zstd for zram compression and the firmware loader which the other PR doesn't do.
