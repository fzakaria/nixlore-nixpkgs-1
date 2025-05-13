From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixf-diagnose: init at 0.1.2
Date: Tue, 13 May 2025 06:53:03 +0000
Message-ID: <406649.c2875259545@nixpkgs.nixlore.dev>
In-Reply-To: <406649@nixpkgs.nixlore.dev>
References: <406649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406649#issuecomment-2875259545
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for your work on this!
> 
> Note, that `nixf-diagnose` doesn't seem to follow the [treefmt formatter specification](https://treefmt.com/formatters-spec/) right now. To make use of this in CI eventually, it would need to support calling with multiple files as arguments and without the `--input` prefix for them.

I don't know why a linter should conform a "formatters-spec", could you elaborate your point?
