From: "ronnychevalier" <ronnychevalier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich should not check for new versions
Date: Mon, 27 Apr 2026 22:51:57 +0000
Message-ID: <352230.c4331040002@nixpkgs.nixlore.dev>
In-Reply-To: <352230@nixpkgs.nixlore.dev>
References: <352230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352230#issuecomment-4331040002
X-GitHub-Login: ronnychevalier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I think this issue can be closed since `services.immich.settings.newVersionCheck.enabled` is available on stable and default to `false`.
