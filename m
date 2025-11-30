From: "moneroexamples" <moneroexamples@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: waypipe: vulkan application crashes
Date: Sun, 30 Nov 2025 04:05:59 +0000
Message-ID: <416495.c3592172800@nixpkgs.nixlore.dev>
In-Reply-To: <416495@nixpkgs.nixlore.dev>
References: <416495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416495#issuecomment-3592172800
X-GitHub-Login: moneroexamples
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox also crashes when used through waypipe. Disabling GPU solves the problem:

```
waypipe --no-gpu ssh  user@host  firefox
```
