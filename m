From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift
Date: Mon, 11 Nov 2024 07:25:59 +0000
Message-ID: <327836.c2467417581@nixpkgs.nixlore.dev>
In-Reply-To: <327836@nixpkgs.nixlore.dev>
References: <327836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327836#issuecomment-2467417581
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shishkin it has only been fixed for 3 days on master: https://hydra.nixos.org/jobset/nixpkgs/trunk#tabs-jobs (filter for `swiftPackages.swift-unwrapped`). It is yet to be propagated to unstable: https://nixpk.gs/pr-tracker.html?pr=354192
