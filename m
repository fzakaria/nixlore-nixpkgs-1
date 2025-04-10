From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openssh: 9.9p2 -> 10.0p2
Date: Thu, 10 Apr 2025 19:17:11 +0000
Message-ID: <397626.c2794922324@nixpkgs.nixlore.dev>
In-Reply-To: <397626@nixpkgs.nixlore.dev>
References: <397626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397626#issuecomment-2794922324
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I diffed the configure flags, and two of the more interesting new ones are one that allows compiling sshd with support for locking the entire process into RAM to prevent swapping, and another that seems to do security key authentication in a separate process.
