From: "f0x52" <f0x52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Betaflight Configurator won't launch.
Date: Sun, 06 Sep 2026 11:31:58 +0000
Message-ID: <305779.c5558926789@nixpkgs.nixlore.dev>
In-Reply-To: <305779@nixpkgs.nixlore.dev>
References: <305779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305779#issuecomment-5558926789
X-GitHub-Login: f0x52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just came across this same issue as well, this package hasn't been updated since 2024. The [2025.12.1 release](https://github.com/betaflight/betaflight-configurator/releases?page=1#release-2025.12.1) switched from using nw.js to being a browser-based PWA (and Android app), some more info at https://betaflight.com/docs/wiki/app#why-the-move-to-a-web-app.
A hosted version is available at app.betaflight.com; this package could be replaced with a web build like we do for Matrix web clients (Element/Cinny), or deprecated without replacement, given it's outdated and broken?
