From: "plaflamme" <plaflamme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qemu
Date: Tue, 24 Sep 2024 14:02:18 +0000
Message-ID: <344013.c2371384112@nixpkgs.nixlore.dev>
In-Reply-To: <344013@nixpkgs.nixlore.dev>
References: <344013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344013#issuecomment-2371384112
X-GitHub-Login: plaflamme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed! Looks like adding `inputs.flakelight.follows = "flakelight";` to `flakelight-darwin` did the trick. Thanks!
