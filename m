From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotultimate: init at 2025.2.4
Date: Wed, 16 Oct 2024 15:02:21 +0000
Message-ID: <348402.c2417100601@nixpkgs.nixlore.dev>
In-Reply-To: <348402@nixpkgs.nixlore.dev>
References: <348402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348402#issuecomment-2417100601
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is not clear to me what would the use case be here

For this package it's really so the update script doesn't crash when there is no update
```
update-source-version: error: Failed to replace source URL 'https://download.jetbrains.com/resharper/dotUltimate.2024.2.6/JetBrains.dotTrace.macos-arm64.2024.2.6.dmg' to 'https://download.jetbrains.com/resharper/dotUltimate.2024.2.6/JetBrains.dotTrace.macos-arm64.2024.2.6.dmg' in 'dotultimate.dottrace'!
```
