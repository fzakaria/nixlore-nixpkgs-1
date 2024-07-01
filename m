From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Mon, 01 Jul 2024 01:19:04 +0000
Message-ID: <322573.c2198864021@nixpkgs.nixlore.dev>
In-Reply-To: <322573@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#issuecomment-2198864021
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this makes wrangler build as far as nix is concerned but the binary itself still has some issues

```
Error: Cannot find module 'unenv'
```

Eventually this probably should be resolved too if it happens on other machines, but I'm not entirely sure the reasons/solution for that issue.
