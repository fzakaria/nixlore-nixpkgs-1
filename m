From: "Golbinex" <Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discuss how many versions of Kernel flavors to keep
Date: Sat, 23 Aug 2025 18:51:02 +0000
Message-ID: <346018.c3217255590@nixpkgs.nixlore.dev>
In-Reply-To: <346018@nixpkgs.nixlore.dev>
References: <346018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346018#issuecomment-3217255590
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest to keep at least two linux-hardened LTS versions so users have an option to keep using older kernel if they encounter issues on a newer one.
For example, after upgrading to 25.05, I encountered major GPU issues on 6.12 kernel and had to keep using 6.6 before the issue was fixed.
