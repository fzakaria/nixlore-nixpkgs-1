From: "bwlang" <bwlang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why do I get GRUB 452 Pointer out of range when upgrading to 23.11?
Date: Sat, 16 Mar 2024 00:57:39 +0000
Message-ID: <293038.c2000869099@nixpkgs.nixlore.dev>
In-Reply-To: <293038@nixpkgs.nixlore.dev>
References: <293038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293038#issuecomment-2000869099
X-GitHub-Login: bwlang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same issue, but discovered that it is not 100% reproducible.  Retrying 4 times resulted in a successful boot (i first went back to older versions, which also showed the same error).
