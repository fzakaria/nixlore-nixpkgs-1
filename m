From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.insightface: mark as broken on aarch64-linux
Date: Mon, 17 Jun 2024 12:29:36 +0000
Message-ID: <320521.r2122779839@nixpkgs.nixlore.dev>
In-Reply-To: <320521@nixpkgs.nixlore.dev>
References: <320521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320521#pullrequestreview-2122779839
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This seems to be related to https://github.com/microsoft/onnxruntime/issues/10038, found some related issue here in nixpkgs: https://github.com/NixOS/nixpkgs/pull/319053#issuecomment-2167713362

I guess marking it as broken for aarch64 is good until this is resolved. Thanks :)

Reviewed-by: oddlama <oddlama@users.noreply.github.com>
