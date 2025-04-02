From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mum: init at 0.5.1
Date: Wed, 02 Apr 2025 07:40:18 +0000
Message-ID: <391666.r2734947818@nixpkgs.nixlore.dev>
In-Reply-To: <391666@nixpkgs.nixlore.dev>
References: <391666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391666#pullrequestreview-2734947818
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

https://github.com/mum-rs/mum/blob/main/README.md#optional-features

Optional features, while being on by default, should be easy to configure with an `override`.

https://github.com/mum-rs/mum/blob/fe7f460f8ce5d5e0e638be9e53dc79fb0b14e0ba/mum/Cargo.toml#L17-L18

I would expect to see `withNotifications ? true` & `withOgg ? true`.
