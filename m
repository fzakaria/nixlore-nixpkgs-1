From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: warn against zero-byte or missing shell completion files
Date: Tue, 09 Jul 2024 21:26:12 +0000
Message-ID: <325591.rc1671258804@nixpkgs.nixlore.dev>
In-Reply-To: <325591.rc1669035959@nixpkgs.nixlore.dev>
References: <325591@nixpkgs.nixlore.dev> <325591.rc1669035959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325591#discussion_r1671258804
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/installShellFiles.section.md b/doc/hooks/installShellFiles.section.md
> @@ -25,3 +25,17 @@ The `installShellCompletion` function takes one or more paths to shell completio
>    '';

Yeah, makes sense. Removed the duplicated code and moved the line about fifo/named fd closer to its actual example.
