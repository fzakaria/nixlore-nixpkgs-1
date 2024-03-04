From: "khionu" <khionu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fido2luks
Date: Mon, 04 Mar 2024 23:07:02 +0000
Message-ID: <288865.c1977624670@nixpkgs.nixlore.dev>
In-Reply-To: <288865@nixpkgs.nixlore.dev>
References: <288865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288865#issuecomment-1977624670
X-GitHub-Login: khionu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue filed upstream, fix was a simple update to `libcryptsetup-rs` as well as a `cargo update` for good measure.
