From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bootspec: do not render initrd secrets needlessly
Date: Wed, 07 Feb 2024 22:59:25 +0000
Message-ID: <278609.c1933074194@nixpkgs.nixlore.dev>
In-Reply-To: <278609@nixpkgs.nixlore.dev>
References: <278609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278609#issuecomment-1933074194
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pkosel if you have an entry in your bootloaded that has 23.11, boot into it, remove  all generations for unstable, and  then you should be able to run nixos-rebuild again

if ( like me ) you didn't have any old generations in your bootloader menu, then you need to have unstable+revert of this PR, and then also remove all generations from unstable

feel free to ask follow up questions, I can elaborate
