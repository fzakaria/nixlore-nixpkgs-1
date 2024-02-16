From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf_25: 25.2 -> 25.3
Date: Fri, 16 Feb 2024 10:17:35 +0000
Message-ID: <289224.c1948105015@nixpkgs.nixlore.dev>
In-Reply-To: <289224@nixpkgs.nixlore.dev>
References: <289224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289224#issuecomment-1948105015
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> anyone can comment on CI errors?

Yes, they are caused by `python3Packages.protobuf` not building with this version.
It was already the case with 25.2, hence not a regression.
I am working on a fix before updating the default `protobuf` to `protobuf_25`.

(See discussion in #264902)
