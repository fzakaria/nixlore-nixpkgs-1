From: "dustinlyons" <dustinlyons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: docker on `aarch64-darwin`
Date: Wed, 15 Nov 2023 21:50:33 +0000
Message-ID: <267685.c1813315858@nixpkgs.nixlore.dev>
In-Reply-To: <267685@nixpkgs.nixlore.dev>
References: <267685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267685#issuecomment-1813315858
X-GitHub-Login: dustinlyons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed reverting https://github.com/NixOS/nixpkgs/commit/2318de70529d5b15293037943e470c1d77c4cb2c resolves the issue.
