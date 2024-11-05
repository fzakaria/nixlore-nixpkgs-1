From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] apple-sdk: propagate the `libutil` library
Date: Tue, 05 Nov 2024 21:38:02 +0000
Message-ID: <353873.c2458198164@nixpkgs.nixlore.dev>
In-Reply-To: <353873@nixpkgs.nixlore.dev>
References: <353873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353873#issuecomment-2458198164
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems fine. A good test would be to build Python with `darwin-libutil.patch` disabled and Neovim with https://github.com/NixOS/nixpkgs/pull/346946 reverted.
