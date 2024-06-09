From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_(BROKEN_DOWNGRADE)_Update_request:_nomad_1.7.7_=E2=86=92_1.?= =?utf-8?q?8_(was_1.8)?=
Date: Sun, 09 Jun 2024 06:59:21 +0000
Message-ID: <318450.c2156356154@nixpkgs.nixlore.dev>
In-Reply-To: <318450@nixpkgs.nixlore.dev>
References: <318450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318450#issuecomment-2156356154
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as I mentioned in #317835:

what probably should be done is add `# nixpkgs-update: no auto update` in the file, OR fix the update script, OR move this line

https://github.com/NixOS/nixpkgs/blob/4f6eb3c339773fc03bab9685a4cda75b661c6581/pkgs/applications/networking/cluster/nomad/default.nix#L55

to `aliases.nix` (since iirc `nixpkgs-update` won't update `nomad_1_7` past 1.7.x, but `nomad` as an attrname has no such restriction in its eyes)
