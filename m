From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Tue, 14 Oct 2025 09:06:38 +0000
Message-ID: <421125.c3400838588@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3400838588
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I've noticed that somehow performance impact [with](https://github.com/NixOS/nixpkgs/actions/runs/18410334902?pr=421125) all logic in `check-meta.nix` is less that [before](https://github.com/NixOS/nixpkgs/actions/runs/18407603393?pr=421125) - all numbers went noticeably down.
