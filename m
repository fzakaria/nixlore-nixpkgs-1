From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: turn `settings` into a submodule
Date: Sun, 31 Mar 2024 12:12:42 +0000
Message-ID: <296616.c2028686586@nixpkgs.nixlore.dev>
In-Reply-To: <296616@nixpkgs.nixlore.dev>
References: <296616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296616#issuecomment-2028686586
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkRenamedOptionModule` makes sure that settings.port is set then and yields a warning. Declared here: https://github.com/NixOS/nixpkgs/pull/296616/files#diff-1eb0d5f14641b3640a20d71e7d4e1a9b9efcca7b152f5115f4029651bcff5817R46
