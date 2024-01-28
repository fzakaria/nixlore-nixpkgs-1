From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `awesome` is missing inputs
Date: Sun, 28 Jan 2024 18:50:02 +0000
Message-ID: <284596.c1913688552@nixpkgs.nixlore.dev>
In-Reply-To: <284596@nixpkgs.nixlore.dev>
References: <284596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284596#issuecomment-1913688552
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is an issue of CMake incorrectly reporting pkg-config dependencies. It can be safely ignored.

See also https://github.com/NixOS/nixpkgs/pull/265463
