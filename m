From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wastebin: fix build on darwin
Date: Mon, 01 Jul 2024 05:14:58 +0000
Message-ID: <323545.c2199253466@nixpkgs.nixlore.dev>
In-Reply-To: <323545@nixpkgs.nixlore.dev>
References: <323545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323545#issuecomment-2199253466
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no idea how darwin community builder is configured, it's possible that the sandbox is enabled, and you need to add `__darwinAllowLocalNetworking = true;`.

Does that affect hydra?
