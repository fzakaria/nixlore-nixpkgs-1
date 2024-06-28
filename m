From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update beanhub-cli and its deps
Date: Fri, 28 Jun 2024 10:17:03 +0000
Message-ID: <321866.c2196576274@nixpkgs.nixlore.dev>
In-Reply-To: <321866@nixpkgs.nixlore.dev>
References: <321866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321866#issuecomment-2196576274
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg eval is breaking on `beanhub-cli`:

```
FAILED tests/test_post_processor.py::test_extract_imported_transactions[simple-transactions-expected0]
```

Can you investigate? If it's a flaky test, please disable it using `disabledTests` (see [docs](https://nixos.org/manual/nixpkgs/unstable/#using-pytestcheckhook)).
