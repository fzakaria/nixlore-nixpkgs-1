From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: add missing darwin dependencies
Date: Fri, 04 Oct 2024 17:35:31 +0000
Message-ID: <334243.c2394224637@nixpkgs.nixlore.dev>
In-Reply-To: <334243@nixpkgs.nixlore.dev>
References: <334243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2394224637
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you don’t mind the full rebuild to test, the rework is open at https://github.com/NixOS/nixpkgs/pull/346043.

To change the SDK, add it to your build inputs (e.g., `apple-sdk_11` for the 11.3 SDK). If you need to set the deployment target, use `darwinMinVersionHook` for the required version (e.g., `darwinMinVersionHook "11.0”`).
