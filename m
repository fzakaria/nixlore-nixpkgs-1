From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] korrect: init at 0.1.3
Date: Tue, 06 May 2025 17:24:53 +0000
Message-ID: <403417.c2855373916@nixpkgs.nixlore.dev>
In-Reply-To: <403417@nixpkgs.nixlore.dev>
References: <403417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403417#issuecomment-2855373916
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nicolas-goudry Regarding

```
buildInputs = lib.optionals stdenv.isDarwin [
  darwin.apple_sdk.frameworks.Security
];
```

In our testing this wasn't necessary, so I am a bit hesitant to just add it. I will keep this in mind should the need come up though.
