From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-{unwrapped,desktop}: 4.5.0 -> 4.5.1
Date: Thu, 06 Mar 2025 14:02:37 +0000
Message-ID: <387356.c2703940078@nixpkgs.nixlore.dev>
In-Reply-To: <387356@nixpkgs.nixlore.dev>
References: <387356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387356#issuecomment-2703940078
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cinnyapp/cinny-desktop/issues/369 seems related to this, and the fact that cinny-desktop uses tauri v1 (which uses `webkit2gtk-4.0` which is deprecated) and needs to be migrated to tauri v2 (upstream issue: https://github.com/cinnyapp/cinny-desktop/issues/398) which uses `webkit2gkt-4.1`
