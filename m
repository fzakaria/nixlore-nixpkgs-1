From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] linuxPackages.openafs: Patch for Linux kernel 6.15
Date: Mon, 02 Jun 2025 02:53:36 +0000
Message-ID: <411616.c2928512454@nixpkgs.nixlore.dev>
In-Reply-To: <411616@nixpkgs.nixlore.dev>
References: <411616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411616#issuecomment-2928512454
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther That failure is in `linux_5_4` itself (not in `openafs`), and it [isn’t new](https://hydra.nixos.org/build/298183913).
