From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relive: init at 1.0.4687
Date: Wed, 27 Mar 2024 00:49:10 +0000
Message-ID: <299343.c2021723547@nixpkgs.nixlore.dev>
In-Reply-To: <299343@nixpkgs.nixlore.dev>
References: <299343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299343#issuecomment-2021723547
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're a hero! Thank you for packaging this so quickly. It builds perfectly.

Unfortunately, though, it looks like I'll need to open a ticket with upstream as it apparently expects the game files in the working directory of the binary. It doesn't look in XDG dirs for the game files. 

![image](https://github.com/NixOS/nixpkgs/assets/37268985/39f4ad60-7011-4891-8eea-316a6690193f)

Symlinking the binary from the store to the game folder works, though.

![image](https://github.com/NixOS/nixpkgs/assets/37268985/4b56c59f-3598-433c-8db0-a5096b9407d5)

Edit: You can also just cd to the game files location in the terminal and run `relive`, but it should probably be different. Gonna approve anyway as the package is fine and works.
