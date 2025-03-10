From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ecc: fails to compile test file
Date: Mon, 10 Mar 2025 17:07:54 +0000
Message-ID: <388518.c2711274938@nixpkgs.nixlore.dev>
In-Reply-To: <388518@nixpkgs.nixlore.dev>
References: <388518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388518#issuecomment-2711274938
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The wrapper has not works normally. I'll raise a pr fixing that.

I'll change the `--prefix` to `--set` since the former one relies on the user profile environment variables.
