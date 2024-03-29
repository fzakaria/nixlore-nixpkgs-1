From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttermanager: init at 2.5.1
Date: Fri, 29 Mar 2024 03:53:30 +0000
Message-ID: <276937.r1967792143@nixpkgs.nixlore.dev>
In-Reply-To: <276937@nixpkgs.nixlore.dev>
References: <276937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276937#pullrequestreview-1967792143
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

![image](https://github.com/NixOS/nixpkgs/assets/17243347/3a71ed51-1783-417f-8f2f-7a0db6947320)

Works fine for me 👍🏻 Thanks :)
You can test it depending on your desktop-env's application drawer or e.g. on sway something like rofi/wofi it should show up there (might need re-login) with logo and you should be able to start the app successfully.

Result of `nixpkgs-review pr 276937` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- buttermanager
- buttermanager.dist

Reviewed-by: SebTM <SebTM@users.noreply.github.com>
