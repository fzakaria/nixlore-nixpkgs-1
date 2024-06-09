From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-tools: init at 0.1.2
Date: Sun, 09 Jun 2024 22:27:41 +0000
Message-ID: <304836.c2156817534@nixpkgs.nixlore.dev>
In-Reply-To: <304836@nixpkgs.nixlore.dev>
References: <304836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304836#issuecomment-2156817534
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean? Testing whether it works with `mdbook`?

Yes, a thing like

```nix
  passthru.tests = {
    version = testers.testVersion {
      package = mdbook-tools;
      version = "v${version}";
    };
  };
```
