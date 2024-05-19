From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.curio (impurity issue?)
Date: Sun, 19 May 2024 12:35:19 +0000
Message-ID: <312780.c2119221896@nixpkgs.nixlore.dev>
In-Reply-To: <312780@nixpkgs.nixlore.dev>
References: <312780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312780#issuecomment-2119221896
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. I was unable to reproduce even while running `stress`, but the provided log proved a race condition i found while reading the test. Fixed in https://github.com/NixOS/nixpkgs/pull/312874
