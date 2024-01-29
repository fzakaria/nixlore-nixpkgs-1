From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf_25: 25.1 -> 25.2
Date: Mon, 29 Jan 2024 11:19:14 +0000
Message-ID: <284713.c1914483639@nixpkgs.nixlore.dev>
In-Reply-To: <284713@nixpkgs.nixlore.dev>
References: <284713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284713#issuecomment-1914483639
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg complains because `protobuf.passthru.tests` (i.e. the resulting `python311Packages.protobuf`) fails to build.
This is already the case on `master` and is not caused by this update.

We will have to deal with that at some point though. At least before setting the default version of `protobuf` to `protobuf_25`.
