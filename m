From: "codyhahn" <codyhahn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: floorp sometimes crashes when navigating youtube
Date: Sat, 21 Jun 2025 17:59:29 +0000
Message-ID: <418473.c2993699626@nixpkgs.nixlore.dev>
In-Reply-To: <418473@nixpkgs.nixlore.dev>
References: <418473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418473#issuecomment-2993699626
X-GitHub-Login: codyhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps unrelated, but I am also experiencing constant crashes using Floorp on nixos-unstable within Hyprland. I don't currently have access to my computer, but I can post my detailed system information later. I am using an AMD 7800XT on x86_64-linux. (NixOS)

For me, the crash is happening on seemingly any website. It started directly after I switched my Hyprland config to be UWSM managed with `programs.hyprland.withUWSM = true`. When I switch back, the crashes no longer occur. I have also tested vanilla Firefox, and does not have the same issue for me, nor does any other application. Whether Floorp is UWSM managed with `uwsm app` command also has no effect.
