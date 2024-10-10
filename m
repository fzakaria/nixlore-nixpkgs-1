From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Thu, 10 Oct 2024 12:09:37 +0000
Message-ID: <347651.c2404918481@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2404918481
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thoughts about the existing https://github.com/hyprwm/Hyprland/blob/main/example/hyprland-session.service? I was planning on configuring it through meson/cmake.

> Perhaps we can get upstream to make such a `hypr-session.target` an official thing and add logic to the compositor to handle it so that the target works without any hyprland user config similar to the systemd env vars integration.

Will look into this.
