From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpit: 1.22.1 -> 1.23.2
Date: Wed, 19 Mar 2025 20:46:45 +0000
Message-ID: <384340.c2738072507@nixpkgs.nixlore.dev>
In-Reply-To: <384340@nixpkgs.nixlore.dev>
References: <384340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384340#issuecomment-2738072507
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>        > panic: open /etc/protocols: operation not permitted
> ```

This is a known issue with sandboxed builds on darwin, unfortunately.
