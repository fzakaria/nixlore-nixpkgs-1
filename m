From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simple64: init at 2024.09.1; simple64-netplay-server: init at 2024.06.1
Date: Thu, 04 Apr 2024 14:57:24 +0000
Message-ID: <301287.c2037443634@nixpkgs.nixlore.dev>
In-Reply-To: <301287@nixpkgs.nixlore.dev>
References: <301287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301287#issuecomment-2037443634
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I just needed to expose more than the 45000 port.
Now it works fine for me cross-nix-machine.
Not sure about the `&` in your paths
