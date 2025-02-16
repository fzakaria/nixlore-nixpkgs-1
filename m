From: "mahyarmirrashed" <mahyarmirrashed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.udev.extraRules doesnt work with udev rules that use uaccess
Date: Sun, 16 Feb 2025 14:57:00 +0000
Message-ID: <308681.c2661468606@nixpkgs.nixlore.dev>
In-Reply-To: <308681@nixpkgs.nixlore.dev>
References: <308681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308681#issuecomment-2661468606
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj See https://wiki.archlinux.org/title/Udev#Allowing_regular_users_to_use_devices .
They seem to already know that it was an issue: https://github.com/systemd/systemd/issues/4288#issuecomment-348166161
