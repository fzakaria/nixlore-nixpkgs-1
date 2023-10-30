From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llef: init at unstable-2023-10-18
Date: Mon, 30 Oct 2023 11:40:09 +0000
Message-ID: <261840.r1703886800@nixpkgs.nixlore.dev>
In-Reply-To: <261840@nixpkgs.nixlore.dev>
References: <261840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261840#pullrequestreview-1703886800
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this package ends up in the `llvmPackages` hierarchy rather?
This way, you can do `llvmPackages_15.lldbPlugins.llef` for example.

Or I would rewire a `lldbPlugins` attrset inside of `llvmPackages` and reinject `lldb` from there. Otherwise, it's hard to have coherent package sets.
