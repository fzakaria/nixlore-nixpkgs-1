From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [SOLVED] sddm hangs on boot with message `Started session c1 of User sddm`
Date: Thu, 06 Mar 2025 18:30:05 +0000
Message-ID: <385679.c2704636371@nixpkgs.nixlore.dev>
In-Reply-To: <385679@nixpkgs.nixlore.dev>
References: <385679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385679#issuecomment-2704636371
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't looked at which commit introduced that change, but I did another upgrade (`sudo nixos-rebuild switch --upgrade`) last night and the problem went away. I am now able to log in using SDDM without any issues. I suggest any of you affected by this issue upgrade yours as well, especially if you are on `unstable`.

I can confirm this issue no longer happens on d69ab0d.
