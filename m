From: "wgordon17" <wgordon17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vllm
Date: Thu, 05 Jun 2025 16:52:32 +0000
Message-ID: <413831.c2945252466@nixpkgs.nixlore.dev>
In-Reply-To: <413831@nixpkgs.nixlore.dev>
References: <413831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413831#issuecomment-2945252466
X-GitHub-Login: wgordon17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vllm-project/vllm/issues/15450 looks related, likely resolved by upgrading the version vllm in nixpkgs (`0.8.3` -> `0.9.0.1`)
