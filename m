From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] misskey: clean up & 2024.11.0 -> 2025.6.3
Date: Wed, 09 Jul 2025 15:43:17 +0000
Message-ID: <423156.c3053133811@nixpkgs.nixlore.dev>
In-Reply-To: <423156@nixpkgs.nixlore.dev>
References: <423156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423156#issuecomment-3053133811
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be good now, the build failure is caused by missing `xcodebuild`, which is in `xcbuild`.
