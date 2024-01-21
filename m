From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fennel-ls: init at 0.1.0
Date: Sun, 21 Jan 2024 15:12:57 +0000
Message-ID: <281653.c1902666965@nixpkgs.nixlore.dev>
In-Reply-To: <281653@nixpkgs.nixlore.dev>
References: <281653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281653#issuecomment-1902666965
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you move the commits around and rebase a bit to make it look like this? It's important that you add yourself to the maintainer list in the commit before the commit with the package.

```
maintainers: add yisraeldov
fennel-ls: init at 0.1.0
```

It might be a good idea to mark the PR as draft if you're unsure if you've rebased correctly. A wrong rebase can lead to pinging a lot of people.
