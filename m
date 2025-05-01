From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Thu, 01 May 2025 09:29:31 +0000
Message-ID: <402086.c2844489242@nixpkgs.nixlore.dev>
In-Reply-To: <402086@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#issuecomment-2844489242
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something must've slipped through. I have definitely checked that the `jpkl` worked before. Now I get:
```ShellSession
$ nix-build -A pkl
[...]
$ file ./result/bin/pkl
./result/bin/pkl: data
```
