From: "chopper2000uk" <chopper2000uk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/opensnitch: add FwOptions.ConfigPath option
Date: Thu, 11 Jun 2026 11:58:23 +0000
Message-ID: <418776.c4680272728@nixpkgs.nixlore.dev>
In-Reply-To: <418776@nixpkgs.nixlore.dev>
References: <418776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418776#issuecomment-4680272728
X-GitHub-Login: chopper2000uk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `services.opensnitch.settings.FwOptions.ConfigPath` option can be set to override the default, which is now reflecting the value in the documentation.  And the `tmpfiles.rules` have now been replaced by `environment.etc` links to the packages default config files.
