From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torzu: drop
Date: Mon, 12 May 2025 13:45:36 +0000
Message-ID: <406445.r2833292872@nixpkgs.nixlore.dev>
In-Reply-To: <406445@nixpkgs.nixlore.dev>
References: <406445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406445#pullrequestreview-2833292872
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It looks like we switched to a fork opened by the PR author in https://github.com/NixOS/nixpkgs/pull/388823 without any review scrutiny. Even [that fork’s readme](https://git.ynh.ovh/liberodark/torzu/src/commit/eaa9c9e3a46eb5099193b11d620ddfe96b6aec83/README.md) says:

> A lot of fake Torzu websites have popped up. These are not mine. **This project will not have a clearnet website for the foreseeable future!** I highly advice against downloading anything from these websites, specially if their intention is clearly to make money through advertisements.

Regardless of the Nintendo side of it, I don’t think we can support packages without canonical clearnet upstreams in Nixpkgs, at least in the absence of a `fetchtor` or something. I agree that we probably shouldn’t package at least this specific software.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
