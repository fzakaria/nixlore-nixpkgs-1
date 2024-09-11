From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wealthfolio
Date: Wed, 11 Sep 2024 11:25:31 +0000
Message-ID: <341027.c2343367250@nixpkgs.nixlore.dev>
In-Reply-To: <341027@nixpkgs.nixlore.dev>
References: <341027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341027#issuecomment-2343367250
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve provided the nix code for the package in my initial comment. Unfortunately, the output from wealthfolio doesn’t appear to offer much insight:
```
** (wealthfolio:3343384): WARNING **: 13:21:13.427: webkit_settings_set_enable_offline_web_application_cache is deprecated and does nothing.
Crumb data initialized successfully.
Syncing history quotes for all assets...
```
I'm not sure if there's a flag to enable more verbose output.
