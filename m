From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Sun, 04 May 2025 17:44:00 +0000
Message-ID: <309327.c2849334670@nixpkgs.nixlore.dev>
In-Reply-To: <309327@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#issuecomment-2849334670
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to launch celeste, it appears that it cannot launch, due to `<olympus path>/lib/olympus/suppress-output` not existing. The build script for olympus-unwrapped should copy the script(https://github.com/EverestAPI/Olympus/blob/main/suppress-output.sh) to the mentioned `$out/lib/olympus/suppress-output` path.
