From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plocate prints results twice with default configuration
Date: Tue, 16 Jan 2024 22:22:48 +0000
Message-ID: <281271.c1894616586@nixpkgs.nixlore.dev>
In-Reply-To: <281271@nixpkgs.nixlore.dev>
References: <281271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281271#issuecomment-1894616586
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plocate maintainer says they do not consider this to be a bug in plocate, and is intentional behavior.  Rather than setting the environment variable, could we just make a wrapper script for `plocate` that uses the NixOS-configured dbpath, if we don't want to re-build `plocate` itself when the path is changed?
