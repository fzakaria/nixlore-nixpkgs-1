From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghstack: init at 0.9.3
Date: Sun, 15 Sep 2024 22:03:51 +0000
Message-ID: <341572.c2351806793@nixpkgs.nixlore.dev>
In-Reply-To: <341572@nixpkgs.nixlore.dev>
References: <341572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341572#issuecomment-2351806793
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests can be enabled with:
```nix
  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook expecttest graphql-core ufmt git ];

  preCheck = ''
    export HOME=$TMPDIR
  '';
```

But it requires https://github.com/NixOS/nixpkgs/pull/342150
