From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: add new hooks
Date: Sun, 26 Jan 2025 19:15:04 +0000
Message-ID: <370869.c2614554116@nixpkgs.nixlore.dev>
In-Reply-To: <370869@nixpkgs.nixlore.dev>
References: <370869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370869#issuecomment-2614554116
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to see some examples of packages helped by these hooks, at the very least.

Here's some Github search where it would be used:
- `addBinToPathHook`: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20export%20PATH%3D%24out%2Fbin%3A%24PATH&type=code
- `writableTmpDirAsHomeHook`: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+export+HOME%3D&type=code
