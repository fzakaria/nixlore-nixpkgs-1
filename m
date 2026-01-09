From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend/resume loop on GNOME with `hardware.nvidia.powerManagement` enabled
Date: Fri, 09 Jan 2026 14:51:44 +0000
Message-ID: <336723.c3729226985@nixpkgs.nixlore.dev>
In-Reply-To: <336723@nixpkgs.nixlore.dev>
References: <336723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336723#issuecomment-3729226985
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to open a PR. Also how is the simplified version supposed to differ? It looks the same as https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/commit/44e1cc564b02349adab38e691770f13c0e09951b.patch to me so `fetchpatch` should just work.
