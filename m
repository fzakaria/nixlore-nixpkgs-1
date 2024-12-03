From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetch-cargo-{tarball,vendor}: make cargoRoot argument explicit
Date: Tue, 03 Dec 2024 12:54:24 +0000
Message-ID: <361437.c2514485432@nixpkgs.nixlore.dev>
In-Reply-To: <361437@nixpkgs.nixlore.dev>
References: <361437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361437#issuecomment-2514485432
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those "defaults" do literally nothing, even if one would expect them to be defaults values always passed, they are not present in `@args`.

Yes, they do nothing if you reference them from `args`. This is just to make `__functionArgs` people happy. Of course a more correct approach is to just don't write them at all and use doc-comments everywhere, but we haven't.
