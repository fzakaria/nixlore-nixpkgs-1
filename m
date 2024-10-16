From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenovo-legion: 0.0.12 -> 0.0.18 with patches in master
Date: Wed, 16 Oct 2024 08:32:54 +0000
Message-ID: <348417.c2416096396@nixpkgs.nixlore.dev>
In-Reply-To: <348417@nixpkgs.nixlore.dev>
References: <348417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348417#issuecomment-2416096396
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although patching will work, I think keeping `pyqt5` will only increase the maintenance effort, considering that upstream has switched to `pyqt6`, which means we might have to patch even more things in the future. Also, we'll eventually have to do the switch as `qt5` becomes deprecated.
