From: "HawksDarris" <HawksDarris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wemeet: Crash on wayland when camera activated
Date: Fri, 18 Jul 2025 07:13:25 +0000
Message-ID: <421983.c3087597013@nixpkgs.nixlore.dev>
In-Reply-To: <421983@nixpkgs.nixlore.dev>
References: <421983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421983#issuecomment-3087597013
X-GitHub-Login: HawksDarris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you point me to something about how to create that minimal configuration? 

I tested it on hyprland, cosmic, and gnome, so I don't think the desktop environment is what is causing the problem, but I have never tried niri. 

I think it could be related to my laptop's webcam. I have a Framework laptop that has a hardware switch to turn on and off the webcam. When I have that switched off, I can open the camera settings. It only crashes when the camera (`Bus 003 Device 005: ID 0bda:5634 Realtek Semiconductor Corp. Laptop Camera`) is available.
