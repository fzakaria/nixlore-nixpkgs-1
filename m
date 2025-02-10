From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autobrr: 1.57.0 -> 1.58.0
Date: Mon, 10 Feb 2025 14:59:20 +0000
Message-ID: <379812.r2606109176@nixpkgs.nixlore.dev>
In-Reply-To: <379812@nixpkgs.nixlore.dev>
References: <379812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379812#pullrequestreview-2606109176
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also disable `doInstallCheck` on darwin.
It gives the same error.
