From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Step-CA systemd is using wrong user
Date: Fri, 06 Dec 2024 11:23:59 +0000
Message-ID: <359076.c2522942729@nixpkgs.nixlore.dev>
In-Reply-To: <359076@nixpkgs.nixlore.dev>
References: <359076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359076#issuecomment-2522942729
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cafrays  Does /home/step/.step/config/ca.json contain a path to the database? Because our tests https://github.com/NixOS/nixpkgs/blob/bcb68885668cccec12276bbb379f8f2557aa06ce/nixos/tests/step-ca.nix#L28C17-L31C19 set this explicitly so this probably needs to be correct at least.
