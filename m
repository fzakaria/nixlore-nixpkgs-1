From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Tue, 14 Oct 2025 09:00:06 +0000
Message-ID: <421125.rc2428430398@nixpkgs.nixlore.dev>
In-Reply-To: <421125.patch.0ef545933fb1@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.patch.0ef545933fb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2428430398
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix

A small nitpick, since we're calling them "PURLs" now, not "pURLs", keep it consistent in comments (also a couple of comments below):

```suggestion
          # search for a PURL in the following order:
          # - locally set
          # - src.meta.purl
          # - srcs[].meta.purl (for purls only)
```
