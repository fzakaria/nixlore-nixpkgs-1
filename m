From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Sun, 28 Jul 2024 11:55:34 +0000
Message-ID: <310474.c2254491177@nixpkgs.nixlore.dev>
In-Reply-To: <310474@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#issuecomment-2254491177
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gador nixos doesn't often have /opt, all files are saved in /var/lib. Fhsenv can't so this.

If I understand `buildFHSenv` correctly, it simulates a FHS compliant filesystem for the binary to run in. So `NixOS` does not need to have an `/opt` directory. 
See https://nixos.org/manual/nixpkgs/unstable/#sec-fhs-environments for more details.
