From: "wenjinnn" <wenjinnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hiddify-next: init at 1.1.1
Date: Sun, 02 Jun 2024 07:24:08 +0000
Message-ID: <303085.c2143731442@nixpkgs.nixlore.dev>
In-Reply-To: <303085@nixpkgs.nixlore.dev>
References: <303085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303085#issuecomment-2143731442
X-GitHub-Login: wenjinnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like after 24.05 release, `appimageTools.wrapType2` behavior changed. after 24.05, this command will fail:
```
    mv $out/bin/hiddify-next-1.1.1 $out/bin/hiddify
```
now the location `$out/bin/hiddify-next-1.1.1` change to `$out/bin/hiddify-next`, so I make some change to adapt this behavior.
