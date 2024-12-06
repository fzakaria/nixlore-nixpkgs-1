From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbctl: 0.14 -> 0.16
Date: Fri, 06 Dec 2024 13:22:36 +0000
Message-ID: <332560.r2484831992@nixpkgs.nixlore.dev>
In-Reply-To: <332560@nixpkgs.nixlore.dev>
References: <332560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332560#pullrequestreview-2484831992
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ran a few `sbctl` commands from this PR. Looks okay, merging

There seems be a breaking change with the configuration format.

```
old configuration detected. Please use `sbctl setup --migrate`
```

Nothing Lanzaboote can't adapt with.

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
