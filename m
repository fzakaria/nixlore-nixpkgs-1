From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] widevine-cdm: add aarch64 support
Date: Tue, 07 Jul 2026 20:44:30 +0000
Message-ID: <343393.c4908599033@nixpkgs.nixlore.dev>
In-Reply-To: <343393@nixpkgs.nixlore.dev>
References: <343393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343393#issuecomment-4908599033
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be great if someone could thread an option to use the nixpkgs-provided widevine through the firefox builders, and have that exposed somewhere in the `programs.firefox` config namespace. Then this should "just work" on aarch64 and amd64 if the option is set.
