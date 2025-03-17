From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal: Update 1.20.0 breaks screensharing
Date: Mon, 17 Mar 2025 08:59:18 +0000
Message-ID: <390558.c2728654842@nixpkgs.nixlore.dev>
In-Reply-To: <390558@nixpkgs.nixlore.dev>
References: <390558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390558#issuecomment-2728654842
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting.

I was unable to reproduce it in a fresh VM with GNOME Shell Wayland session at c80f6a7e10b39afcc1894e02ef785b1ad0b0d7e5 – the test page screen casting triggers the XDP prompt and then shares screen just fine.

cc niri maintainers @iogamaster, @foo-dogsquared, @sodiboo, @getchoo
