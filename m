From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asitop -> macpm: fix python application build (Darwin-only) and migrate to maintained fork 'macpm'
Date: Sat, 12 Apr 2025 08:57:56 +0000
Message-ID: <397213.c2798745359@nixpkgs.nixlore.dev>
In-Reply-To: <397213@nixpkgs.nixlore.dev>
References: <397213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397213#issuecomment-2798745359
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
P.S. You are recommended to run ASITOP with `sudo asitop`
```

This looks like a hint that the program doesn't handle root correctly. I guess they created the tmpfile with root, and tried to remove it with non-root rights. I think better to create an upstream issue. 👀
