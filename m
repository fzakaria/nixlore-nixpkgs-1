From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Fri, 19 Jan 2024 15:36:27 +0000
Message-ID: <271885.c1900642167@nixpkgs.nixlore.dev>
In-Reply-To: <271885@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#issuecomment-1900642167
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From ofborg:
```
Checking runtime dependencies for authentik-2023.10.6-py3-none-any.whl
  - djangorestframework-guardian not installed
  - dumb-init not installed
```

Of note, recently python3.12 has become the default, and dependency version checking is re-enabled
