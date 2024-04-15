From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: remove `python` from dependencies
Date: Mon, 15 Apr 2024 16:54:40 +0000
Message-ID: <304313.c2057385774@nixpkgs.nixlore.dev>
In-Reply-To: <304313@nixpkgs.nixlore.dev>
References: <304313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304313#issuecomment-2057385774
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `python3Minimal`:

```
/nix/store/alhc12yiq632b0v72wr16akkbcjm171p-fish-3.7.1                    14.6M  119.7M
```

Which is already much better.

Are we all OK to use `python3Minimal`?
