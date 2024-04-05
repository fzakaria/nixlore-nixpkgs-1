From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox guest make `nixos-rebuild switch` very slow at `setting up tmpfiles` step.
Date: Fri, 05 Apr 2024 11:14:21 +0000
Message-ID: <301808.c2039537407@nixpkgs.nixlore.dev>
In-Reply-To: <301808@nixpkgs.nixlore.dev>
References: <301808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301808#issuecomment-2039537407
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Thatoo Please check if the problem also occurs on unstable. Quite a lot of logic of the guest additions packaging was changed not so long ago.
