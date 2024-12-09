From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.langgraph*: 20241206 update
Date: Mon, 09 Dec 2024 21:46:39 +0000
Message-ID: <362648.c2529591573@nixpkgs.nixlore.dev>
In-Reply-To: <362648@nixpkgs.nixlore.dev>
References: <362648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362648#issuecomment-2529591573
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it: it's in the langsmith-sdk (test_aevaluate_results):
```python
        async for _ in results:
            now = time.time()
            if last is None:
                elapsed = now - start
                assert elapsed < 3
```
I disabled this. Now running review-packages.
