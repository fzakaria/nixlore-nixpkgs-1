From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beammp-launcher: init at 2.4.0
Date: Sun, 29 Jun 2025 20:32:49 +0000
Message-ID: <413940.r2969434555@nixpkgs.nixlore.dev>
In-Reply-To: <413940@nixpkgs.nixlore.dev>
References: <413940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413940#pullrequestreview-2969434555
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
[29/6/2025 15:32:14] [INFO] BeamMP Launcher v2.4.0
[29/6/2025 15:32:15] [ERROR] GET to https://backend.beammp.com/sha/launcher?branch=&pk= failed: SSL peer certificate or SSH remote key was not OK
[29/6/2025 15:32:15] [ERROR] Curl error: SSL certificate problem: certificate rejected
[29/6/2025 15:32:15] [ERROR] GET to https://backend.beammp.com/version/launcher?branch=&pk= failed: SSL peer certificate or SSH remote key was not OK
[29/6/2025 15:32:15] [ERROR] Curl error: SSL certificate problem: certificate rejected
[29/6/2025 15:32:15] [INFO] Launcher version is up to date. Latest version:
[29/6/2025 15:32:15] [INFO] IMPORTANT: You MUST keep this window open to play BeamMP!
[29/6/2025 15:32:15] [ERROR] The game directory was not found.
[29/6/2025 15:32:15] [ERROR] Exception in main(): filesystem error: cannot get file size: No such file or directory [/integrity.json]
[29/6/2025 15:32:15] [INFO] Closing in 5 seconds
[29/6/2025 15:32:15] [INFO] If this keeps happening, contact us on either: Forum: https://forum.beammp.com, Discord: https://discord.gg/beammp
```

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
