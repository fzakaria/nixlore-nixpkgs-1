From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: Add option for password unlock retries + fix annoying issue
Date: Thu, 15 May 2025 21:41:46 +0000
Message-ID: <407078.c2885118944@nixpkgs.nixlore.dev>
In-Reply-To: <407078@nixpkgs.nixlore.dev>
References: <407078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407078#issuecomment-2885118944
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm talking about "not being able to reach emergency mode at all without editing cmdline", because we set tries=0, deviating from the defaults users would expect.
