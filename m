From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: auto-detect native version and patch file-events
Date: Sun, 19 May 2024 22:01:40 +0000
Message-ID: <277721.c2119372705@nixpkgs.nixlore.dev>
In-Reply-To: <277721@nixpkgs.nixlore.dev>
References: <277721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277721#issuecomment-2119372705
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Successes

Results `gradle{,_{6,7}}/bin/gradle` all execute fine.

### Failures

#### `gscan2pdf`

2/1171 tests failed, I don't see how they are related. See [gscan2pdf.log](https://github.com/NixOS/nixpkgs/files/15370878/gscan2pdf.log).

#### `corretto*`

Compilations warnings (errors?) don't see how these are related:
- [corretto19.log](https://github.com/NixOS/nixpkgs/files/15370877/corretto19.log)
- [corretto17.log](https://github.com/NixOS/nixpkgs/files/15370879/corretto17.log)
- [corretto11.log](https://github.com/NixOS/nixpkgs/files/15370880/corretto11.log)

#### `ganttproject-bin`, `moneydance`

Logs are empty.
