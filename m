From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plex: access to media libraries not working anymore
Date: Thu, 23 May 2024 10:28:34 +0000
Message-ID: <313879.c2126765190@nixpkgs.nixlore.dev>
In-Reply-To: <313879@nixpkgs.nixlore.dev>
References: <313879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313879#issuecomment-2126765190
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was added two weeks ago:
[nixos/plex: add systemd hardening configuration](https://github.com/NixOS/nixpkgs/commit/201a5ff61faa1552c31ec6dd3389c9aa31e2b486)

I would imagine that might be the culprit. Specifically:

    ProtectHome = true;

The above basically stops Plex from seeing anything inside your home folder.
