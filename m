From: "Cybolic" <Cybolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes when opened
Date: Tue, 19 Dec 2023 22:08:39 +0000
Message-ID: <275384.c1863540232@nixpkgs.nixlore.dev>
In-Reply-To: <275384@nixpkgs.nixlore.dev>
References: <275384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275384#issuecomment-1863540232
X-GitHub-Login: Cybolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with an AMD card, using the mesa packages (`mesa.driver` + 32bit and `mesa.opencl`) on KDE Plasma X11. Only difference is that Steam is installed through home-manager, but both the system and hm are on unstable.

UPDATE: Steam works when rolling back home-manager's nixpkgs to revision `4ce1a2ab6fb9494914a2d696aa3a848027cd394d` (just before the merged PR @jjpe mentioned) whilst keeping the system on the latest revision, so I suppose that limits the affected packages (I don't have any "system" or desktop environment packages in home-manager)
