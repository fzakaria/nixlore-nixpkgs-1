From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron_33-bin: mark as insecure because it's EOL, electron-source.electron_33: remove as it's EOL
Date: Tue, 22 Apr 2025 09:48:59 +0000
Message-ID: <397918.c2820784711@nixpkgs.nixlore.dev>
In-Reply-To: <397918@nixpkgs.nixlore.dev>
References: <397918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397918#issuecomment-2820784711
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After chatting with @emilylange on Matrix, I've removed my changes to the chromium version conditional to let the chromium maintainers handle that part of the cleanup in a separate PR, improving backportability of this PR.
