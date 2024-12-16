From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] python312Packages.scapy: 2.6.0 -> 2.6.1
Date: Mon, 16 Dec 2024 17:46:04 +0000
Message-ID: <365633.c2546264090@nixpkgs.nixlore.dev>
In-Reply-To: <365633@nixpkgs.nixlore.dev>
References: <365633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365633#issuecomment-2546264090
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4 packages failed to build:

3 of them failed on the base branch, one of passed when I rebuilt it (`home-assistant-component-tests.govee_ble`). So this PR seem regression free.
