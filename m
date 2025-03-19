From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Wed, 19 Mar 2025 22:57:15 +0000
Message-ID: <388463.c2738410542@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-2738410542
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed a few small mistakes & applied some more suggestions, also made sure that e.g. `legacyPackages.${system}.dovecot` redirects to (in this case) dovecot 2.4 and tested all builds locally

module still wip
