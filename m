From: "Quince-Pie" <Quince-Pie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Sun, 05 Jan 2025 21:42:28 +0000
Message-ID: <351516.c2571759761@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-2571759761
X-GitHub-Login: Quince-Pie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try enabling `programs.steam.gamescopeSession`
```
    programs.steam.gamescopeSession.enable = true;
```
