From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 SDDM prompts for password despite the user not having one (NixOS ISO)
Date: Wed, 29 May 2024 04:15:19 +0000
Message-ID: <293964.c2136480542@nixpkgs.nixlore.dev>
In-Reply-To: <293964@nixpkgs.nixlore.dev>
References: <293964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293964#issuecomment-2136480542
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey it looks like it's now escalated to where if I hit "Switch User" the entire system locks up and have to restart the computer. And even worse, the issue still occurs! The oddest thing is however, is that it *doesn't* occur on an installed NixOS instance; none of my computers have this sort of problem (but I have a password set with autologin disabled for my user so that may be the difference).
