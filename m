From: "speelbarrow" <speelbarrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add darwin support
Date: Wed, 28 Jan 2026 15:51:34 +0000
Message-ID: <420528.c3812106076@nixpkgs.nixlore.dev>
In-Reply-To: <420528@nixpkgs.nixlore.dev>
References: <420528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420528#issuecomment-3812106076
X-GitHub-Login: speelbarrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested [f9d4b9f](https://github.com/NixOS/nixpkgs/commit/f9d4b9f46310f77c4aa1267094473f30fa9e3d09), ...

Sorry if this is a silly question -- this is my first time working on a Nixpkgs ticket, I want to make sure I'm getting the process right. In order to test a specific commit, do I need to do anything more than swap out the `nix-channel` to point to the tarball for that specific commit, and then rebuild the system?
