From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fuc
Date: Thu, 27 Mar 2025 19:13:58 +0000
Message-ID: <380520.c2759151991@nixpkgs.nixlore.dev>
In-Reply-To: <380520@nixpkgs.nixlore.dev>
References: <380520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380520#issuecomment-2759151991
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to require rust nightly, and `env.RUSTC_BOOTSTRAP=1` isn't enough,
