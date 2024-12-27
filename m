From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: reiser4progs and partitionmanager after staging-next 2024-12-04 #361878
Date: Fri, 27 Dec 2024 02:59:38 +0000
Message-ID: <367696.c2563262772@nixpkgs.nixlore.dev>
In-Reply-To: <367696@nixpkgs.nixlore.dev>
References: <367696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367696#issuecomment-2563262772
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could it be useful?
> [00a8abb](https://github.com/NixOS/nixpkgs/commit/00a8abb5e1ddc9438e70245a229941782de0d9d3)

No. The error from reiser4progs is an real error (mismatched parameter order, resulting in mismatched type) rather than a false alarm. I don't really wanna fix it because it's unmaintained anyway.

I opened #368474
