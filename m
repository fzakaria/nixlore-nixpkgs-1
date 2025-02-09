From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webpack-cli: 5.1.4 -> 6.0.1
Date: Sun, 09 Feb 2025 09:14:30 +0000
Message-ID: <379373.c2646139804@nixpkgs.nixlore.dev>
In-Reply-To: <379373@nixpkgs.nixlore.dev>
References: <379373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379373#issuecomment-2646139804
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey im not totally sure why but when I try to review this PR, looks like the nixpkgs-review script is attempting to fetch a bunch of packages
```(bash)
nix-shell -p nixpkgs-review --run "nixpkgs-review pr 379373"
```
![image](https://github.com/user-attachments/assets/0cf721d7-6784-4d0b-9725-feca294732df)
