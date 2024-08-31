From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-info: fix build
Date: Sat, 31 Aug 2024 10:24:39 +0000
Message-ID: <338155.c2322854028@nixpkgs.nixlore.dev>
In-Reply-To: <338155@nixpkgs.nixlore.dev>
References: <338155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338155#issuecomment-2322854028
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed it as @alyssais suggested to remove `#![deny(warnings)]` with `substituteInPlace --replace-fail`

(and rebased to current `master`)
