From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: Support systemd initrd
Date: Thu, 28 Mar 2024 09:20:13 +0000
Message-ID: <291750.c2024741623@nixpkgs.nixlore.dev>
In-Reply-To: <291750@nixpkgs.nixlore.dev>
References: <291750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291750#issuecomment-2024741623
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we don't really have a way to say "if stage 1 fails, drop straight into a shell", which is the currently expected behavior of the ISO.

IMO systemd's emergency shell fulfills this use case adequately, even if it's not the same exact behaviour as before.
