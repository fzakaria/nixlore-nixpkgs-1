From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tab: re-enable darwin tests
Date: Thu, 10 Jul 2025 05:33:46 +0000
Message-ID: <423882.c3055636748@nixpkgs.nixlore.dev>
In-Reply-To: <423882@nixpkgs.nixlore.dev>
References: <423882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423882#issuecomment-3055636748
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please test those with sandbox = true. This is what most people test with, naturally

Thank you for the reminder, will re-test all related PRs with sandbox = true. Is there a consensus though about which sandbox setting most people use on Darwin? I thought everyone else runs with `relaxed` because it allows custom sandbox profiles:

```
error: derivation '/nix/store/6il2lwzhf8nwcws9cn6fxqdiph85vfjd-fish-4.0.2.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'
```
