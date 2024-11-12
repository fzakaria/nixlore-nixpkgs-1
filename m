From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs - ldconfig warnings
Date: Tue, 12 Nov 2024 09:25:34 +0000
Message-ID: <352717.c2470017285@nixpkgs.nixlore.dev>
In-Reply-To: <352717@nixpkgs.nixlore.dev>
References: <352717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352717#issuecomment-2470017285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We probably can but the warnings are not fatal or important really. 

I just noticed that when using console tools like esphome which spawns platformio multiple times, you get quite a log spam.

Before we piped the output to /dev/null. I tried hacking some c++ together but I really don't have a plan what I am doing.
