From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/userborn: explictly check that stage1 systemd is enabled
Date: Sat, 12 Oct 2024 19:40:19 +0000
Message-ID: <346402.c2408680327@nixpkgs.nixlore.dev>
In-Reply-To: <346402@nixpkgs.nixlore.dev>
References: <346402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346402#issuecomment-2408680327
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Ok. In sops-nix, I need to enforce this though, because userborn don't give any other api to work with.

Maybe I'm misunderstanding but you just need to order your service after `userborn.service`, right? How does that depend on systemd initrd?
