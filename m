From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer-tools: mention PulseAudio+PipeWire instead of ALSA+PulseAudio in generated config
Date: Tue, 06 Feb 2024 09:21:36 +0000
Message-ID: <271668.r1864646745@nixpkgs.nixlore.dev>
In-Reply-To: <271668@nixpkgs.nixlore.dev>
References: <271668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271668#pullrequestreview-1864646745
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Should probably also have `alsa.enable = true;` for legacy apps, and maybe some note about what those even mean, but overall agree.

Reviewed-by: K900 <K900@users.noreply.github.com>
