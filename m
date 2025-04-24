From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oama: wrap binary with libsecret and gpg optionally
Date: Thu, 24 Apr 2025 12:11:28 +0000
Message-ID: <401420.c2827393035@nixpkgs.nixlore.dev>
In-Reply-To: <401420@nixpkgs.nixlore.dev>
References: <401420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401420#issuecomment-2827393035
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes build fine on `x86_64-linux` and `aarch64-linux`.

I am not quite sure about the conventional way of fixing paths of run‐time dependencies in nixpkgs, but I think that it would be possible to achieve this also by either:

- Replacing the binary names without introducing a patch, by directly replacing the string literals, which might ease maintenance of the package, or
- wrapping the binary and adding the dependencies to its `PATH`.
