From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Second monitor stops working after nvidia update
Date: Sat, 21 Sep 2024 14:54:58 +0000
Message-ID: <324252.c2365215777@nixpkgs.nixlore.dev>
In-Reply-To: <324252@nixpkgs.nixlore.dev>
References: <324252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324252#issuecomment-2365215777
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/pull/336334
- Fixed a bug, introduced in 555.58, where some DVI outputs would not work with HDMI monitors.
