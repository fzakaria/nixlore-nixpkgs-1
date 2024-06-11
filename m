From: "Alanazane" <Alanazane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa 24.0.7 Breaks FFXIV running via XIVLauncher on Intel Arc GPU's
Date: Tue, 11 Jun 2024 05:01:51 +0000
Message-ID: <318914.c2159798018@nixpkgs.nixlore.dev>
In-Reply-To: <318914@nixpkgs.nixlore.dev>
References: <318914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318914#issuecomment-2159798018
X-GitHub-Login: Alanazane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My brother has been experiencing a very similar crash for a while now across different duties with his Arc a750 on both nobara and NixOS (this doesn't seem to be at all specific to NixOS).
While trying to investigate this I did find this potentially similar i915 kernel driver [issue](https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/10549) with the same ecode we had `i915 0000:03:00.0: [drm] GPU HANG: ecode 12:1:85dff5fb.`
