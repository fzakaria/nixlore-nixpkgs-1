From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions-gui: init at 0.4.4
Date: Tue, 26 Mar 2024 17:55:27 +0000
Message-ID: <269518.c2021123355@nixpkgs.nixlore.dev>
In-Reply-To: <269518@nixpkgs.nixlore.dev>
References: <269518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269518#issuecomment-2021123355
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the wifi thing on my PC with a wifi dongle, worked fine. Weird.
Anyways, I realize that because this is started as a systemd service, it has no idea about `$PATH` so it can't open apps without full paths to them, which is not the most convenient thing.
I have been looking for a solution on how to pass environment variables from the user environment to a service, but I haven't found a working way to do it. I'll keep looking into it.
