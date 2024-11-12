From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Tue, 12 Nov 2024 08:18:12 +0000
Message-ID: <347651.c2469866624@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2469866624
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, if Hyprland is used with UWSM, it seems to leak python3 into the environment? Does this happen for you all? 

If yes, we may need to fix our packaging.
