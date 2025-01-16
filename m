From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.4 -> 0.5.5
Date: Thu, 16 Jan 2025 07:43:06 +0000
Message-ID: <373234.c2594738106@nixpkgs.nixlore.dev>
In-Reply-To: <373234@nixpkgs.nixlore.dev>
References: <373234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373234#issuecomment-2594738106
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails on `aarch64-linux`:
> 
> ```
> Running phase: installPhase
> cp: missing destination file operand after '/nix/store/4wcrf57b0mavzidx6b9z78k4wcrh3jxa-ollama-0.5.5/lib/'
> Try 'cp --help' for more information.
> ```

This issue is still making the `aarch64-linux` build fail.
