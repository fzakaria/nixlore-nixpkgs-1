From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Marvin v3: Tracking a PR's lifecycle
Date: Wed, 25 Jun 2025 19:20:03 +0000
Message-ID: <371069.c3005882589@nixpkgs.nixlore.dev>
In-Reply-To: <371069@nixpkgs.nixlore.dev>
References: <371069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371069#issuecomment-3005882589
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can a priviledged bot inspect if any committer is subscribed? If yes then any interaction + remaining subscribed can count as satisfying `4.review: needs committer`

We can test. I just unsubscribed *and* subscribed to this very issue. When I do this: `gh api /repos/NixOS/nixpkgs/issues/371069/timeline --jq '.[].event'`, then I get a sequence of:

```
unsubscribed
subscribed
```

(not at the end anymore after this comment).

The question is - can you see those, too? Both of them?
