From: "Sntx626" <Sntx626@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Thu, 20 Jun 2024 00:11:20 +0000
Message-ID: <264454.c2179597493@nixpkgs.nixlore.dev>
In-Reply-To: <264454@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#issuecomment-2179597493
X-GitHub-Login: Sntx626
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be followed up by a PR adding an FHS wrapper for `portmaster-start app`, so that we don't have to rely on the `-devmode` flag and browser in the future.

A little bit of discussion around that already happened in https://github.com/safing/portmaster/issues/306
