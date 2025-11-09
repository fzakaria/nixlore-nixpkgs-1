From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No options to set permissions on initrd secrets
Date: Sun, 09 Nov 2025 16:03:43 +0000
Message-ID: <391578.c3508481242@nixpkgs.nixlore.dev>
In-Reply-To: <391578@nixpkgs.nixlore.dev>
References: <391578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391578#issuecomment-3508481242
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please post a config snippet that demonstrates the breakage. This should work fine as long as you use systemd credentials with `LoadCredential=`.
