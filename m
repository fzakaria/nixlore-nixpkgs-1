From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pipewire with gstreamerSupport = false;
Date: Sun, 21 Jul 2024 08:33:49 +0000
Message-ID: <328854.c2241527617@nixpkgs.nixlore.dev>
In-Reply-To: <328854@nixpkgs.nixlore.dev>
References: <328854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328854#issuecomment-2241527617
X-GitHub-Login: software-artificer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry do you mean set the `gstreamer-device-provider` to always be false or completely remove the `gstreamerSupport` as an option? Because I prefer the abilitiy to turn as many unnecessary dependencies as practically possible on my system (better stability and security).
