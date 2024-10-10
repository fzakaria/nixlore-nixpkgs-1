From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: let systemd setup /etc/machine-id
Date: Thu, 10 Oct 2024 11:12:43 +0000
Message-ID: <327552.c2404804482@nixpkgs.nixlore.dev>
In-Reply-To: <327552@nixpkgs.nixlore.dev>
References: <327552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327552#issuecomment-2404804482
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the solution here is to add an empty `/etc/machine-id` to the EROFS
