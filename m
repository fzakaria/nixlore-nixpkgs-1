From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Private Internet Access VPN
Date: Thu, 10 Oct 2024 19:10:01 +0000
Message-ID: <347539.c2405849989@nixpkgs.nixlore.dev>
In-Reply-To: <347539@nixpkgs.nixlore.dev>
References: <347539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347539#issuecomment-2405849989
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at the code and I think (1) I need to remove the dependency on sops-nix and (2) move away from activationScripts (aren't they removed, or at least deprecated from NixOS now?).

I don't have enough time/energy to do that now, so I'm just dumping the module files here, if anyone wants to have a look: [pia.zip](https://github.com/user-attachments/files/17333051/pia.zip)
