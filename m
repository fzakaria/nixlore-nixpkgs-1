From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight-qt: 5.0.1 -> 6.0.0
Date: Wed, 12 Jun 2024 17:16:27 +0000
Message-ID: <318940.rc1636835394@nixpkgs.nixlore.dev>
In-Reply-To: <318940.rc1634040596@nixpkgs.nixlore.dev>
References: <318940@nixpkgs.nixlore.dev> <318940.rc1634040596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318940#discussion_r1636835394
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/moonlight-qt/darwin.diff b/pkgs/applications/misc/moonlight-qt/darwin.diff

Sorry, the commits are not in v6.0.0 yet, https://github.com/moonlight-stream/moonlight-qt/commit/83811e2a077b78409cf79ed77b8437041159ad88 https://github.com/moonlight-stream/moonlight-qt/commit/640ac3f9fe90197c826c9694942b9cd7be53f757

Maybe we should use `fetchpatch` to apply them instead of using `darwin.diff`?
