From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openpace: init at 1.1.3
Date: Wed, 12 Mar 2025 09:37:58 +0000
Message-ID: <386287.r2677730740@nixpkgs.nixlore.dev>
In-Reply-To: <386287@nixpkgs.nixlore.dev>
References: <386287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386287#pullrequestreview-2677730740
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the presence of `$out/bin/example` intentional?
```
results/openpace-x86_64-linux
├── bin
│   ├── cvc-create
│   ├── cvc-print
│   ├── eactest
│   └── example
```
