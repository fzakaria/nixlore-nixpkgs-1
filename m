From: "Aadniz" <Aadniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SearXNG service: Categories are always alphabetically sorted
Date: Mon, 23 Feb 2026 07:59:45 +0000
Message-ID: <292648.c3943219750@nixpkgs.nixlore.dev>
In-Reply-To: <292648@nixpkgs.nixlore.dev>
References: <292648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292648#issuecomment-3943219750
X-GitHub-Login: Aadniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe creating a new option like `services.searx.extraConfig` could be a solution for this? Being able to provide a free to type multi-line yaml config for example.
