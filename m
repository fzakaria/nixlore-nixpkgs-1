From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] voicevox: 0.23.0 -> 0.24.1; voicevox-engine: 0.23.0 -> 0.24.0; voicevox-core: 0.15.7 -> 0.15.8; python313Packages.kanalizer: init at 0.1.1
Date: Fri, 27 Jun 2025 10:23:16 +0000
Message-ID: <420296.c3012502578@nixpkgs.nixlore.dev>
In-Reply-To: <420296@nixpkgs.nixlore.dev>
References: <420296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420296#issuecomment-3012502578
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force pushed a fix to `kanalizer`'s version.
Also, I could remove the `pythonRelaxDeps` from `voicevox-engine`, since it no longer uses poetry which used to set a lot of version upper bounds automatically
