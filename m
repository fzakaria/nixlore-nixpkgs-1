From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 08 Apr 2025 19:36:17 +0000
Message-ID: <388463.c2787480770@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-2787480770
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`53cccf2bc3135a475eed915bea4eb6fb7b125af8` contains the module changes for 2.4 (without the generator and everything else)

Note: I didn't test this commit with an actual running dovecot instance, just validated the config format with `doveconf`.

also we'll probably be aiming for 25.11 with this, so I'll update that when adding the generator back one of the next days :p
