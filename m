From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: python3.12-torch is marked as broken, refusing to evaluate.
Date: Mon, 31 Mar 2025 18:35:15 +0000
Message-ID: <379354.c2767080669@nixpkgs.nixlore.dev>
In-Reply-To: <379354@nixpkgs.nixlore.dev>
References: <379354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379354#issuecomment-2767080669
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your issue will be fixed by [#367695](https://github.com/NixOS/nixpkgs/pull/367695) , I've built it locally with rocmSupport=true and it worked. Though good luck trying to build it, I barely managed it with 96 cores and 300Gb RAM in total. RAM is critical, cores are not.

https://github.com/NixOS/nixpkgs/pull/367695 got merged last week. It should be part of the next `staging-next` cycle, and once that's in it should be in the binary cache, so this can be closed?
