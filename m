From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.137.6 -> 0.141.2
Date: Thu, 27 Jun 2024 09:50:02 +0000
Message-ID: <317564.r2144857712@nixpkgs.nixlore.dev>
In-Reply-To: <317564@nixpkgs.nixlore.dev>
References: <317564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317564#pullrequestreview-2144857712
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works great here on Plasma 6.1! :)

Next release will likely bring us collaboration support, I'm currently preparing the necessary changes to get https://github.com/zed-industries/zed/pull/13343 to build in nixpkgs. Also this theoretically finally makes zed-editor build on darwin too, but unfortunately that'll be blocked until we get newer macOS SDKs in nixpkgs because of the dependency on ScreenCaptureKit (also see https://github.com/NixOS/nixpkgs/pull/229210#issuecomment-2191312353).

Reviewed-by: niklaskorz <niklaskorz@users.noreply.github.com>
