From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Mon, 11 Nov 2024 03:26:11 +0000
Message-ID: <316975.c2467158296@nixpkgs.nixlore.dev>
In-Reply-To: <316975@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#issuecomment-2467158296
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have an Nvidia GPU, make sure you have the monado-vulkan-layers (it's in unstable) installed in `opengl.extraPackages`, that's probably what is causing the segfault. As for VRC, some race condition results in EAC getting angry lol. You can reduce the chances by limiting VRC to a couple cores on start but you may just have to relaunch until it works.
