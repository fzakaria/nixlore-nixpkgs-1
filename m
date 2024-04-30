From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.mmengine: 0.10.3 -> 0.10.4
Date: Tue, 30 Apr 2024 15:34:52 +0000
Message-ID: <306192.c2085692633@nixpkgs.nixlore.dev>
In-Reply-To: <306192@nixpkgs.nixlore.dev>
References: <306192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306192#issuecomment-2085692633
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> may i ask what the previous failures were? where they transitive failures from wasmer or was it mmengine itself that broke?

If I remember well, they were transitive from `wasmer`. Rebasing after  #307913 solved the issue.
