From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight-qt: 6.0.1 -> 6.1.0
Date: Fri, 18 Oct 2024 03:30:38 +0000
Message-ID: <343717.c2421227595@nixpkgs.nixlore.dev>
In-Reply-To: <343717@nixpkgs.nixlore.dev>
References: <343717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343717#issuecomment-2421227595
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR build fine at its own branch, but failed after merging master:

```
/nix/store/8hlj5zsx64mfj4l3889n94wdadp9s7fm-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/OSMessageNotification.h:120:53: error: expected ';' after top level declarator
```

May caused by qt 6.8 bump?
