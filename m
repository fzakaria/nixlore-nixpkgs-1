From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord crashes after some time - GPU process exited unexpectedly: exit_code=134
Date: Tue, 16 Apr 2024 05:07:32 +0000
Message-ID: <304214.c2058236613@nixpkgs.nixlore.dev>
In-Reply-To: <304214@nixpkgs.nixlore.dev>
References: <304214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304214#issuecomment-2058236613
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your issue might be related to this : https://github.com/electron/electron/issues/41346#issuecomment-2046190134 but I'm not sure, I suggest you investigate if that's the case.

A workaround that should be tested would disabling hardware accel  in discord settings.
