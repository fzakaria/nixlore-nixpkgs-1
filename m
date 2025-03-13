From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pretty-php: init at 0.4.92
Date: Thu, 13 Mar 2025 08:21:37 +0000
Message-ID: <389375.c2720345565@nixpkgs.nixlore.dev>
In-Reply-To: <389375@nixpkgs.nixlore.dev>
References: <389375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389375#issuecomment-2720345565
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might need to add: 

```
nativeCheckInputs = [
  writableTmpDirAsHomeHook
];
```
