From: "ekisu" <ekisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix remote development server
Date: Wed, 06 Nov 2024 19:06:56 +0000
Message-ID: <284857.c2460563242@nixpkgs.nixlore.dev>
In-Reply-To: <284857@nixpkgs.nixlore.dev>
References: <284857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284857#issuecomment-2460563242
X-GitHub-Login: ekisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the rebased version, it's working fine. Something that threw me off a bit is that now the `phpstorm-remote-dev-server run` command does not accept relative paths anymore, but this seems to be more of a JetBrains thing
