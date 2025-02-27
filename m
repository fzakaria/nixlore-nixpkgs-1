From: "PatrickHuetter" <PatrickHuetter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus-ui-canonical: 0.14.6 -> 0.15
Date: Thu, 27 Feb 2025 15:26:40 +0000
Message-ID: <385042.c2688295906@nixpkgs.nixlore.dev>
In-Reply-To: <385042@nixpkgs.nixlore.dev>
References: <385042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385042#issuecomment-2688295906
X-GitHub-Login: PatrickHuetter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much @dennisoderwald ! Pinning the given commit works perfectly! Incus-UI is working again.
I did the following:
```
nixpkgs.url = "github:nixos/nixpkgs?ref=ad53a8451f8083a82c1494f725a4149c0f57335c";
```
