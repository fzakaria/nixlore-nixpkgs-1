From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: add "nvidia" to services.xserver.videoDrivers
Date: Mon, 21 Oct 2024 20:10:01 +0000
Message-ID: <344174.c2427622820@nixpkgs.nixlore.dev>
In-Reply-To: <344174@nixpkgs.nixlore.dev>
References: <344174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344174#issuecomment-2427622820
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@phanirithvij can you confirm, are you saying `hardware.nvidia-toolkit-enable.enable` was `false` and yet this module added `"nvidia"` to `videoDrivers`?~~ EDIT: I misread the report. I concur with @ereslibre
