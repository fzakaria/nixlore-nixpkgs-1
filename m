From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trunk-cli: init at 1.22.15
Date: Mon, 17 Mar 2025 02:47:38 +0000
Message-ID: <390265.c2727898801@nixpkgs.nixlore.dev>
In-Reply-To: <390265@nixpkgs.nixlore.dev>
References: <390265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390265#issuecomment-2727898801
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The launcher is a bash script that downloads the appropriate Trunk CLI version and runs it.

Trunk CLI downloaded  by launcher can not be run on NixOS. So I added this package for NixOS specifically. The launcher is recommended officially if it's available.
