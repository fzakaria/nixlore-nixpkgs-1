From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Thu, 10 Oct 2024 07:01:32 +0000
Message-ID: <347651.c2404212475@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2404212475
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we are waiting for that to be implemented, if this really needs to be dynamic _right now_, hypridle could just be added to systemPackages and then started from hyprland user config file instead.
