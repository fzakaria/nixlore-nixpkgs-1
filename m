From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Thu, 08 May 2025 15:11:02 +0000
Message-ID: <402787.rc2079921129@nixpkgs.nixlore.dev>
In-Reply-To: <402787.patch.7f4a6663c885@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev> <402787.patch.7f4a6663c885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#discussion_r2079921129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/default.nix b/pkgs/applications/networking/instant-messengers/jami/default.nix

Since now there is only jami left which doesn't support a newer wap https://git.jami.net/search?search=webrtc-audio-processing&nav_source=navbar&project_id=9&group_id=9&search_code=true&repository_ref=master

maybe we should turn it into a local override for it? Opinions?
