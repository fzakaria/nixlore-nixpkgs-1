From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hardware.nvidia-container-toolkit.enable` doesn't work with Jetson devices
Date: Thu, 26 Sep 2024 21:11:03 +0000
Message-ID: <344729.c2377945451@nixpkgs.nixlore.dev>
In-Reply-To: <344729@nixpkgs.nixlore.dev>
References: <344729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344729#issuecomment-2377945451
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not familiar with the Jetson devices, as I don't have one. I can see `/dev/nvidiactl` in the listing though.

> IMO, this work should be integrated with the nvidia-container-toolkit module in order to get this working OOTB.

What are the arguments that make the difference in this case?
