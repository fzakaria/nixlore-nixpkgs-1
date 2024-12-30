From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voicevox: 0.20.0 -> 0.22.3; voicevox-engine: 0.20.0 -> 0.22.2; voicevox-core: 0.15.4 -> 0.15.7
Date: Mon, 30 Dec 2024 00:15:14 +0000
Message-ID: <367083.c2564877601@nixpkgs.nixlore.dev>
In-Reply-To: <367083@nixpkgs.nixlore.dev>
References: <367083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367083#issuecomment-2564877601
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like torch is still broken on darwin, so it won't build there.
In any case the app built successfully on both linux platforms
