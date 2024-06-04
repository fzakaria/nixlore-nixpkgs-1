From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fluidsynth MIDI port not detected in Bottles / Heroic / possibly other launchers
Date: Tue, 04 Jun 2024 06:16:40 +0000
Message-ID: <298672.c2146697062@nixpkgs.nixlore.dev>
In-Reply-To: <298672@nixpkgs.nixlore.dev>
References: <298672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298672#issuecomment-2146697062
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you solve it? I have the same issue on Arch Linux

It had to do with a compatibility layer specific to NixOS for prebuilt binaries that expect an FHS environment, so it won't be the same cause on any other distribution.
