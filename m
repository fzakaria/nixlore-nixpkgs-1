From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Step-CA systemd is using wrong user
Date: Fri, 06 Dec 2024 15:38:35 +0000
Message-ID: <359076.c2523517683@nixpkgs.nixlore.dev>
In-Reply-To: <359076@nixpkgs.nixlore.dev>
References: <359076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359076#issuecomment-2523517683
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to name your user and group in the Nixos configuration step-ca as that is currently hardcoded in the module. Alternatively the module user could be made configurable.
