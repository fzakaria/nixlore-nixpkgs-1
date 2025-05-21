From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Use require_once to load override.config.php
Date: Wed, 21 May 2025 06:37:14 +0000
Message-ID: <403434.c2896770087@nixpkgs.nixlore.dev>
In-Reply-To: <403434@nixpkgs.nixlore.dev>
References: <403434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403434#issuecomment-2896770087
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nextcloud will never load the config files twice per request, so I don't think this change makes sense. There must be something else going on.
Could you paste the whole logs, including the stacktrace? Then we might be able to debug it.
