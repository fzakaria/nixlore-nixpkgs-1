From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] centrifugo: 5.4.9 -> 6.1.0
Date: Tue, 08 Apr 2025 12:19:40 +0000
Message-ID: <396824.c2786253842@nixpkgs.nixlore.dev>
In-Reply-To: <396824@nixpkgs.nixlore.dev>
References: <396824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396824#issuecomment-2786253842
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `usage_status` a typo? https://centrifugal.dev/docs/server/configuration#anonymous-usage-stats

```diff
-usage_status.disabled = true;
+usage_stats.disabled = true;
```

Otherwise LGTM, I can merge this in the evening.
