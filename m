From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts: 24.3.1 -> 2024.11.01
Date: Tue, 19 Nov 2024 12:17:42 +0000
Message-ID: <355735.c2485559368@nixpkgs.nixlore.dev>
In-Reply-To: <355735@nixpkgs.nixlore.dev>
References: <355735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355735#issuecomment-2485559368
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke libreoffice:

```
       > file:///build/libreoffice-24.8.2.1//sw/qa/extras/layout/data//tdf56408-no-underflow.fodt:
       > terminating test due to missing font: Noto Sans Hebrew
```
