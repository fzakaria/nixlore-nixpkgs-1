From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: reptyr
Date: Thu, 29 Feb 2024 14:15:25 +0000
Message-ID: <292299.c1971236101@nixpkgs.nixlore.dev>
In-Reply-To: <292299@nixpkgs.nixlore.dev>
References: <292299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292299#issuecomment-1971236101
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it's a kernel param, if we care about tests, they could be handled as a nixos test instead. But I guess they should be disabled when building, yeah
