From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1Password segfaults on startup
Date: Thu, 02 Nov 2023 22:30:46 +0000
Message-ID: <263863.c1791651802@nixpkgs.nixlore.dev>
In-Reply-To: <263863@nixpkgs.nixlore.dev>
References: <263863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263863#issuecomment-1791651802
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very interestingly, I ran into the same issue with [Vesktop](https://github.com/Vencord/Vesktop) today. This is the same error I saw with 1Pass, and they're both Electron apps. Maybe there's some sort of connection?

![image](https://github.com/NixOS/nixpkgs/assets/22406910/1ff09e5f-6de0-476a-aae2-8308e8eabfde)

EDIT: This is definitely a Chromium issue. Looks like it doesn't wanna run on XWayland...
![image](https://github.com/NixOS/nixpkgs/assets/22406910/559c4147-8541-4b84-aa68-f3d3104f696c)
