From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_beeper_3.110.1_=E2=86=92_4.0.623?=
Date: Wed, 02 Apr 2025 20:38:30 +0000
Message-ID: <389967.c2773683624@nixpkgs.nixlore.dev>
In-Reply-To: <389967@nixpkgs.nixlore.dev>
References: <389967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389967#issuecomment-2773683624
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've packaged the new Beeper in NUR and I too ran into some trouble with the desktop entry. Here is how I did it: https://github.com/ymstnt/nur-packages/blob/master/pkgs/beeper/default.nix
> 
> (Since then Beeper fixed the 0x0 thing at least)
> 
> Also, Beeper 4.0.584 is out.

Thanks for the tips! I had tried switching the pname to "beepertexts" but maybe that was causing the problem. So the bin file is "beeper" as well, and only the .desktop file is name "beepertexts" ?
