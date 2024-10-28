From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable systemd-machine-id-commit.service
Date: Mon, 28 Oct 2024 15:38:16 +0000
Message-ID: <351151.c2441937886@nixpkgs.nixlore.dev>
In-Reply-To: <351151@nixpkgs.nixlore.dev>
References: <351151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351151#issuecomment-2441937886
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But I don't think that needs to be handled in nixpkgs. It should be handled by whatever configuration causes the machine-id file to not be persisted under /etc/machine-id directly, in my case preservation.
