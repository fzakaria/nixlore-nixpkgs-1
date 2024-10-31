From: "aidanmaney" <aidanmaney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Thu, 31 Oct 2024 08:08:15 +0000
Message-ID: <351516.c2449274499@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-2449274499
X-GitHub-Login: aidanmaney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, the issue is likely that you're mixing channels. You can't do that right now with graphical applications. Please build your entire system from one channel.

Do you mean these lines:  
```
inputs.wezterm.packages.${pkgs.system}.default
inputs.roc.packages.${pkgs.system}.full
```
