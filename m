From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloop: 2.0.5 -> 2.0.6
Date: Fri, 13 Dec 2024 16:04:20 +0000
Message-ID: <364956.c2541769529@nixpkgs.nixlore.dev>
In-Reply-To: <364956@nixpkgs.nixlore.dev>
References: <364956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364956#issuecomment-2541769529
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I received the `build log is not available` on linux this time when running:
```bash
nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
```
![error](https://github.com/user-attachments/assets/3669a77f-40f9-4384-a691-9ee1851644a1)
