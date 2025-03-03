From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: default to 30
Date: Mon, 03 Mar 2025 11:57:50 +0000
Message-ID: <386348.c2694132757@nixpkgs.nixlore.dev>
In-Reply-To: <386348@nixpkgs.nixlore.dev>
References: <386348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386348#issuecomment-2694132757
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `xdp-tools` is broken now.

Fixed on #386619 (thanks, K900).
Summary: `xdp-tools` uses `emacs` in its build process to generate documentation from an org file, but it failed to recognize Emacs 30 as a valid version.
