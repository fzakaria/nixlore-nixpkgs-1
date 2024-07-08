From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: warn against zero-byte or missing shell completion files
Date: Mon, 08 Jul 2024 17:39:31 +0000
Message-ID: <325591.rc1669035959@nixpkgs.nixlore.dev>
In-Reply-To: <325591.patch.259d274a52f3@nixpkgs.nixlore.dev>
References: <325591@nixpkgs.nixlore.dev> <325591.patch.259d274a52f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325591#discussion_r1669035959
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/installShellFiles.section.md b/doc/hooks/installShellFiles.section.md
> @@ -25,3 +25,17 @@ The `installShellCompletion` function takes one or more paths to shell completio
>    '';

L20 to 24 should probably be removed in favor of the next paragraph?
