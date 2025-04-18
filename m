From: "dweee" <dweee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: streamrip
Date: Fri, 18 Apr 2025 23:35:52 +0000
Message-ID: <399780.c2816354590@nixpkgs.nixlore.dev>
In-Reply-To: <399780@nixpkgs.nixlore.dev>
References: <399780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399780#issuecomment-2816354590
X-GitHub-Login: dweee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to the package rich being updated recently, you'll have to override either the provided package in your system configuration or patch the pyproject.toml to allow rich version 14.0.0 and see if it compiles and functions.
