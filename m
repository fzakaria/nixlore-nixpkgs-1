From: "00prometheus" <00prometheus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cmakeMinimal
Date: Sun, 14 Apr 2024 17:06:33 +0000
Message-ID: <304011.c2054123263@nixpkgs.nixlore.dev>
In-Reply-To: <304011@nixpkgs.nixlore.dev>
References: <304011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304011#issuecomment-2054123263
X-GitHub-Login: 00prometheus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao Oh! Yes, checking journald I had an OOM kill! I increased WSL2 to 16GB (I was previously at 8GB) by putting:

```
[wsl2]
memory=16GB
swap=2GB
```
in my `%USERPROFILE%\.wslconfig` in Windows and now it worked. Thanks for the help!
