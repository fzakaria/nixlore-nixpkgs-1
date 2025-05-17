From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odyssey: mark as broken
Date: Sat, 17 May 2025 20:39:14 +0000
Message-ID: <408110.c2888575118@nixpkgs.nixlore.dev>
In-Reply-To: <408110@nixpkgs.nixlore.dev>
References: <408110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408110#issuecomment-2888575118
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On nixos-23.11, the binary segfaults when started, even without any arguments.

The segfault only occurs when no config is provided, apparently
