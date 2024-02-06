From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer-tools: mention PulseAudio+PipeWire instead of ALSA+PulseAudio in generated config
Date: Tue, 06 Feb 2024 14:54:15 +0000
Message-ID: <271668.c1929953829@nixpkgs.nixlore.dev>
In-Reply-To: <271668@nixpkgs.nixlore.dev>
References: <271668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271668#issuecomment-1929953829
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 Do you know of any such apps? I have not enabled ALSA emulation at all on my daily machine, and I have only encountered one app in ~7 months which failed due to ALSA missing - which was easily fixed via build-time flag to use Pulse instead.
