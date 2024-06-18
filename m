From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.deltalake: init at 0.18.1
Date: Tue, 18 Jun 2024 15:09:21 +0000
Message-ID: <320485.r2125788223@nixpkgs.nixlore.dev>
In-Reply-To: <320485@nixpkgs.nixlore.dev>
References: <320485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320485#pullrequestreview-2125788223
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be better to use system openssl with `openssl-sys`: add `env.OPENSSL_NO_VENDOR = true` and append `openssl` to `buildInputs`.
