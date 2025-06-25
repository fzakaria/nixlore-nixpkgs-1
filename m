From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asahi-audio: init at 3.4
Date: Wed, 25 Jun 2025 00:49:40 +0000
Message-ID: <419428.c3002262173@nixpkgs.nixlore.dev>
In-Reply-To: <419428@nixpkgs.nixlore.dev>
References: <419428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419428#issuecomment-3002262173
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One important change:

```nix
    platforms = [ "aarch64-linux" ];
```

Should this be done instead of `lib.platforms.all` since these files are not usable on machines other than what Asahi Linux currently supports?

-----
Otherwise: removed `${placeholder "out"} for `$(out)`
