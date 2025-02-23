From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.psalm: 6.5.0 -> 6.8.6
Date: Sun, 23 Feb 2025 19:09:29 +0000
Message-ID: <384574.c2677066751@nixpkgs.nixlore.dev>
In-Reply-To: <384574@nixpkgs.nixlore.dev>
References: <384574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384574#issuecomment-2677066751
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The embedded `composer.lock` has been created using PHP 8.2, this is why we can't build PSalm with PHP 8.1.
