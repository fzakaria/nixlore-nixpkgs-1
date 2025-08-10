From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Use require_once to load override.config.php
Date: Sun, 10 Aug 2025 17:22:43 +0000
Message-ID: <403434.c3172779695@nixpkgs.nixlore.dev>
In-Reply-To: <403434@nixpkgs.nixlore.dev>
References: <403434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403434#issuecomment-3172779695
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nextcloud will never load the config files twice per request,

Yet it does, and even if it didn't, nowhere is it guaranteed nor does vanilla Nextcloud need to test for this.

Honestly, I'd rather hear a genuine issue with my PR than "the issue it addresses doesn't exist". What does NixOS lose by implementing this fix?
