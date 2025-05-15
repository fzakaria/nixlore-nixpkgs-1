From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celestegame: init at 1.4.0.0{,+everest.5806}
Date: Thu, 15 May 2025 05:26:11 +0000
Message-ID: <371078.c2882488769@nixpkgs.nixlore.dev>
In-Reply-To: <371078@nixpkgs.nixlore.dev>
References: <371078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371078#issuecomment-2882488769
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember that launching from Olympus worked when I first opened this PR, but it was so long ago that I cannot remember how I set it up. Maybe I misremembered. (Also I somehow didn't write about this in my diary. Also because my `/home` suffered a disk failure in January, my shell history was lost.)

Installing mods works if you set the `writableDir` override. They will be installed to `${writableDir}/Mods`. The existence of `Celeste.exe` doesn't seem to be necessary.
