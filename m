From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yoink: init at 0.5.0
Date: Fri, 17 May 2024 02:04:53 +0000
Message-ID: <312119.c2116495871@nixpkgs.nixlore.dev>
In-Reply-To: <312119@nixpkgs.nixlore.dev>
References: <312119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312119#issuecomment-2116495871
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix your commit history, look into `git rebase -i` - then reorder them so that the add maintainer commit is first (just move the lines around in the resulting editor window), and squash them so you have two commits:

```
maintainers: add hogcycle
yoink: init at 0.5.0
```
