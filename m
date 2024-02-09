From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh PasswordAuthentication should default to "false"
Date: Fri, 09 Feb 2024 22:51:16 +0000
Message-ID: <279808.c1936707192@nixpkgs.nixlore.dev>
In-Reply-To: <279808@nixpkgs.nixlore.dev>
References: <279808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279808#issuecomment-1936707192
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changing the default is asking for problems (a resounding "no" as far as I am concerned). When I introduced the freeform "settings" in the ssh module, it was with the intention of providing a "hardened" ssh config/profile that people could enable. Stuff happens and I haven't had the chance to tackle that (also I am not an ssh expert) but that could be something to think of, and at minimum act as a reference. The hardened profile could be limted to an exemple in the nixos documentation as well.
