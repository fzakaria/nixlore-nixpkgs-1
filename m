From: "phfroidmont" <phfroidmont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Use require_once to load override.config.php
Date: Thu, 20 Nov 2025 13:15:09 +0000
Message-ID: <403434.c3558001958@nixpkgs.nixlore.dev>
In-Reply-To: <403434@nixpkgs.nixlore.dev>
References: <403434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403434#issuecomment-3558001958
X-GitHub-Login: phfroidmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue.
When a user tries to login for the first time using oauth, nextcloud does read `override.config.php` twice.
