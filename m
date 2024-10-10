From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Thu, 10 Oct 2024 04:55:56 +0000
Message-ID: <347651.c2404016927@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2404016927
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the same issue as https://github.com/NixOS/nixpkgs/pull/340874#issuecomment-2365302744

We just need to specify it manually like this: https://github.com/NixOS/nixpkgs/blob/c31898adf5a8ed202ce5bea9f347b1c6871f32d1/nixos/modules/programs/wayland/waybar.nix#L25
