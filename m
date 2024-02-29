From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Thu, 29 Feb 2024 06:12:26 +0000
Message-ID: <282377.c1970475461@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1970475461
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the right approach for a downstream pipewire module that wants to work against nixos-unstable and stable?

https://github.com/tpwrules/nixos-apple-silicon/commit/2baeec1705a47f3b158d8beac79059ccd02ee34c was my approach for what it's worth; see `newHotness`
