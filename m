From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-surgeon: init at 0.1.17
Date: Sat, 12 Dec 2026 17:41:19 +0000
Message-ID: <528046.r6314312365@nixpkgs.nixlore.dev>
In-Reply-To: <528046@nixpkgs.nixlore.dev>
References: <528046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528046#pullrequestreview-6314312365
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212174119.qIo0ivmnWmjnzcOZqD9pBVoHUMajAUPPgkug3lSsvIk@z>

Approved.

One additional suggestion below that I should have spotted the first time, but I don't think it's required to merge. I'll give it another few days just in case anyone else has comments, and merge at that point if there's no further activity.

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · aa994752b26810444f71141fd14eb427c0748824 → aa994752b26810444f71141fd14eb427c0748824\*
```sh
npb -s x86_64-linux --base aa994752b26810444f71141fd14eb427c0748824 --head aa994752b26810444f71141fd14eb427c0748824 --patch 5ac5efa1188a0d16325e7af4b1abd3541b5eb033...6d0d97dd3c89144cbc70032a94c7233df0d14c47
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 1 package
- `git-surgeon`

Reviewed-by: me-and <me-and@users.noreply.github.com>
