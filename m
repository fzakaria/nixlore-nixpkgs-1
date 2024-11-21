From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ufetch: init at 0.3
Date: Thu, 21 Nov 2024 14:21:36 +0000
Message-ID: <266274.c2491346380@nixpkgs.nixlore.dev>
In-Reply-To: <266274@nixpkgs.nixlore.dev>
References: <266274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266274#issuecomment-2491346380
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`packages="$((packages + $( (nix-store -q --requisites "$profile" 2>/dev/null || true) | wc -l)))"`
Should fix the issue about guix I raised above.
