From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Sat, 25 Jan 2025 23:52:17 +0000
Message-ID: <262427.c2614139636@nixpkgs.nixlore.dev>
In-Reply-To: <262427@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#issuecomment-2614139636
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just installed this. First plugin I installed worked straight out of the box: `homebridge-ring`. At first it looked like it crashed while installing, but after logging out and back in the plugin was available and functioning.

That's great to hear!  My last few pushes from a couple months ago added `bash` to the `extraPackages` per the suggestion above, as that also fixes the issue I had with installing the homebridge unifi protect plugin.
