From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platomov-cpumicrocodes: init at 0-unstable-2025-05-12
Date: Mon, 02 Jun 2025 12:35:17 +0000
Message-ID: <413202.c2930473380@nixpkgs.nixlore.dev>
In-Reply-To: <413202@nixpkgs.nixlore.dev>
References: <413202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413202#issuecomment-2930473380
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main reason for the existence of solutions like ucodenix is that AMD allegedly doesn't update microcode for their consumer level CPUs (only for server grade CPUs) through linux-firmware. They are only distributed through BIOS updates.[^1][^2]


This has been observed by other users as well.[^3] Not using the latest BIOS means that you'll be left out. That itself is a security issue that AMD themselves raise.

Admittedly I can not verify the authenticity of [microcodes in platomav's repo](https://github.com/platomav/CPUMicrocodes), but it is claimed that they are signed by their vendors as they come from official sources.

[^1]: https://discourse.nixos.org/t/amd-microcode-updates-not-applying/31923/5
[^2]: https://www.reddit.com/r/NixOS/comments/1gosrtr/amd_doesnt_provide_microcode_updates_for_your_cpu/
[^3]: https://discourse.nixos.org/t/amd-microcode-updates-not-working/13741
