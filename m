From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celestegame: init at 1.4.0.0{,+everest.5806}
Date: Thu, 15 May 2025 05:36:14 +0000
Message-ID: <371078.c2882538108@nixpkgs.nixlore.dev>
In-Reply-To: <371078@nixpkgs.nixlore.dev>
References: <371078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371078#issuecomment-2882538108
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The critical piece of my exploration today was realizing that in order to get launching to work, olympus had to point at the wrapped installation, which is what necessitated the Mods link (to install mods) and the Celeste.exe/dll (to recognize it as a valid installation in the first place). If you can figure out how to get olympus to work with the unwrapped install again that will remove the need for both of these :)
