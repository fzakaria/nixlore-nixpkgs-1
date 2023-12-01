From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doge: move to pkgs/by-name & 3.5.0 -> 3.6.0 & add patch adding a small doge
Date: Fri, 01 Dec 2023 12:26:39 +0000
Message-ID: <267244.r1759712050@nixpkgs.nixlore.dev>
In-Reply-To: <267244@nixpkgs.nixlore.dev>
References: <267244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267244#pullrequestreview-1759712050
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Reorder the history.

1. The first commit for fileset migration:
```
doge: migrate to by-name hierarchy
```

2. The next for the version bump:
```
doge: 3.5.0 -> 3.6.0
```

3. The next one for the patch:
```
doge: patch adding a small doge
```

4. Shouldn't this patch be optional?
