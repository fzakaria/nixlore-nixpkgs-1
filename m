From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: 24.4 -> 25.3
Date: Sun, 07 Jan 2024 13:38:59 +0000
Message-ID: <264902.c1880062796@nixpkgs.nixlore.dev>
In-Reply-To: <264902@nixpkgs.nixlore.dev>
References: <264902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264902#issuecomment-1880062796
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I set the env variable `PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION` to `cpp`, I get:
```
/build/source/python/google/protobuf/internal/api_implementation.py:87: UserWarning: Selected implementation cpp is not available.
```
