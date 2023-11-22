From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Wootomation
Date: Wed, 22 Nov 2023 21:03:39 +0000
Message-ID: <268537.c1823499909@nixpkgs.nixlore.dev>
In-Reply-To: <268537@nixpkgs.nixlore.dev>
References: <268537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268537#issuecomment-1823499909
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to package it, but it seems like one of the node dependencies, `tauri-plugin-log` is a git dependency and it doesn't have a `package-lock.json`. This makes it throw an error, so I couldn't go any further.
