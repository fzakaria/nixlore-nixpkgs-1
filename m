From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch most users from abandoned `libelf` to `elfutils`
Date: Sun, 05 Jan 2025 23:06:56 +0000
Message-ID: <271473.c2571782044@nixpkgs.nixlore.dev>
In-Reply-To: <271473@nixpkgs.nixlore.dev>
References: <271473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271473#issuecomment-2571782044
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this something that needs to be supported in upstream elfutils? Or is this a nixpkgs specific issue?

Yes, it's something that would need upstream support. See for instance https://github.com/avrdudes/avrdude/issues/1653 for Homebrew maintainers struggling with the same thing.
