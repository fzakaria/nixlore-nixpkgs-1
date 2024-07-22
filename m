From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg: make builtin-baseline work
Date: Mon, 22 Jul 2024 15:53:40 +0000
Message-ID: <328937.c2243292284@nixpkgs.nixlore.dev>
In-Reply-To: <328937@nixpkgs.nixlore.dev>
References: <328937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328937#issuecomment-2243292284
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is definitely an improvement. Earlier, I have had to manually override the source to fetch vcpkg with the correct baseline, and patch out the baseline to make it build in a sandbox

However, I am a bit worried about https://github.com/NixOS/nixpkgs/issues/8567. Have you made any considerations about it?
