From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.46.1 -> 0.46.2; hyprland-qtutils: init at 0.1.1
Date: Sun, 22 Dec 2024 12:54:43 +0000
Message-ID: <367113.c2558447140@nixpkgs.nixlore.dev>
In-Reply-To: <367113@nixpkgs.nixlore.dev>
References: <367113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367113#issuecomment-2558447140
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fufexan @JohnRTitor After updating to hyprland 46.1 I get a warning like in this screenshot: https://github.com/hyprwm/Hyprland/issues/8786 can it be fixed in this PR? (I mean adding `hyprland-qtutils` to buildInputs or runtimeInputs (I don't know what is better))
Or should I just use `disable_hyprland_qtutils_check`? (I don't know how required or optional hyprland-qtutils are)
