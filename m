From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] folly: 2023.02.27.00 -> 2024.01.22.00, bump rest of ecosystem to 2024.01.22.00
Date: Sun, 04 Feb 2024 12:50:32 +0000
Message-ID: <285345.c1925738125@nixpkgs.nixlore.dev>
In-Reply-To: <285345@nixpkgs.nixlore.dev>
References: <285345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285345#issuecomment-1925738125
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/blob/4ec0020e841be6f186b712fd90e4cad5c40712e1/pkgs/by-name/README.md#limitations

CI won't complain about new packages in the category hierarchy if it doesn't use `pkgs.callPackage`.

But if you can make it work with the standard `pkgs.callPackage` and move it to `pkgs/by-name`, that would be great :)
