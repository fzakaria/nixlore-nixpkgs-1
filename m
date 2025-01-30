From: "chaos95" <chaos95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetryPlugins.poetry-plugin-shell: Fix tests on darwin
Date: Thu, 30 Jan 2025 03:35:51 +0000
Message-ID: <377874.c2623444744@nixpkgs.nixlore.dev>
In-Reply-To: <377874@nixpkgs.nixlore.dev>
References: <377874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377874#issuecomment-2623444744
X-GitHub-Login: chaos95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can ps be removed from poetry's inputs?

Ah, yes it probably can - I don't think it depends on shellingham anymore, now that the shell functionality has moved out to the plugin. I'll double-check and remove it if that's the case. Update incoming!
