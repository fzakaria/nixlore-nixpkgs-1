From: "epetousis" <epetousis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Sun, 02 Feb 2025 23:23:31 +0000
Message-ID: <344875.c2629610435@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2629610435
X-GitHub-Login: epetousis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I had the same error @mausch was having, I fixed it by setting the FONTCONFIG_PATH and FONTCONFIG_FILE environment variables. [Here's a copy-pasteable example if you need it.](https://github.com/NixOS/nixpkgs/blob/b79ce4c43f9117b2912e7dbc68ccae4539259dda/pkgs/applications/networking/browsers/vivaldi/default.nix#L114-L115)

That doesn't fix the EGL_BAD_PARAMETER issue (visible in the terminal screenshot) that I was also having, which caused the blank screen issue. Not sure how to fix that one.
