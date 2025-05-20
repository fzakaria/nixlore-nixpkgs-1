From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gotenberg-client: 0.9.0 -> 0.10.0
Date: Tue, 20 May 2025 11:30:23 +0000
Message-ID: <403926.c2894000055@nixpkgs.nixlore.dev>
In-Reply-To: <403926@nixpkgs.nixlore.dev>
References: <403926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403926#issuecomment-2894000055
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @a-kenji.  The failure is probably caused by https://github.com/paperless-ngx/paperless-ngx/blob/v2.15.3/pyproject.toml#L44, which only accepts 0.9.x.
