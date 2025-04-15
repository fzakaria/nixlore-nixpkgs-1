From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: allow duplicated dependencies
Date: Tue, 15 Apr 2025 22:46:35 +0000
Message-ID: <387337.c2807698799@nixpkgs.nixlore.dev>
In-Reply-To: <387337@nixpkgs.nixlore.dev>
References: <387337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387337#issuecomment-2807698799
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do NOT merge before we decide on a final design

Whose opinion would you like to hear before merging?

Since this is a breaking change, we have to wait until 2025-05-08 before merging according to https://github.com/NixOS/nixpkgs/issues/390768.

Btw, I successfully built [deltachat-tauri](https://github.com/deltachat/deltachat-desktop/tree/main/packages/target-tauri) using this branch: https://github.com/NixOS/nixpkgs/pull/398998
