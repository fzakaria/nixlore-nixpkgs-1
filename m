From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Come up with a more appropriate flag name for the confusing `--use-remote-sudo`
Date: Wed, 18 Sep 2024 15:00:38 +0000
Message-ID: <342657.c2358718618@nixpkgs.nixlore.dev>
In-Reply-To: <342657@nixpkgs.nixlore.dev>
References: <342657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342657#issuecomment-2358718618
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I'm not familiar with polkit/systemd authentication stuff (I didn't reach that level of nerdness).
2. It looks like you didn't mention the "what would be the new name" part. I agree with "a generic `--authenticate-when-needed`".
3. I don't understand the difference between (1) and (3). I assume that the commands are:
   1 ) `$ nixos-rebuild switch`
   (2) `$ sudo nixos-rebuild switch`)
   3 ) `$ nixos-rebuild switch --use-remote-sudo`
  
   At what point exactly will the password prompt appear in the case of (1)? For the (3), what does "authenticate with sudo" mean? Will it run sudo under the hood? At the very beginning of the command or right before switching itself happens? Does this mean that (1) completely bypasses sudo with some policy-something-something shenanigans/magic?

P.S. BTW, I'm new to NixOS, so I discovered about this flag just a day ago (I'm still configuring the system in a VM for about 2 weeks now, I think I'm close to the MVP).
