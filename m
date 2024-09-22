From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/php: `buildComposerProject2`, disable APCU flags, preventing reproducibility
Date: Sun, 22 Sep 2024 17:18:19 +0000
Message-ID: <343762.c2366880632@nixpkgs.nixlore.dev>
In-Reply-To: <343762@nixpkgs.nixlore.dev>
References: <343762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343762#issuecomment-2366880632
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a workaround as long as https://github.com/composer/composer/pull/12090 is not fixed.
