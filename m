From: "David-Kopczynski" <David-Kopczynski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nav: 1.2.1 -> 1.3.1
Date: Thu, 15 May 2025 12:37:25 +0000
Message-ID: <405425.c2883668516@nixpkgs.nixlore.dev>
In-Reply-To: <405425@nixpkgs.nixlore.dev>
References: <405425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405425#issuecomment-2883668516
X-GitHub-Login: David-Kopczynski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I moved to `update-source-version` and passed the hash manually. This resolved the issue with `aarch64`! (similar approach to https://github.com/NixOS/nixpkgs/blob/60783b25fba9b13675031244a309e4a23468e222/pkgs/applications/editors/vscode/update-vscodium.sh)
