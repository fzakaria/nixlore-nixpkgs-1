From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite, sqlite-analyzer: 3.47.2 -> 3.48.0
Date: Sat, 08 Feb 2025 16:12:51 +0000
Message-ID: <373944.c2645813426@nixpkgs.nixlore.dev>
In-Reply-To: <373944@nixpkgs.nixlore.dev>
References: <373944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373944#issuecomment-2645813426
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `3.49.0` will require a bit more work as it switched `./configure` generation to something that does not support `--oldincludedir`:

```
       > Error: Unknown option --oldincludedir
       > Try: 'configure --help' for options
```

I suggest updating to `3.48.0` in the mean time.
