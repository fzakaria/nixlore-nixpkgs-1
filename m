From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squawk-chat: init at 0.2.3
Date: Wed, 07 Feb 2024 12:04:03 +0000
Message-ID: <286873.r1867588175@nixpkgs.nixlore.dev>
In-Reply-To: <286873@nixpkgs.nixlore.dev>
References: <286873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286873#pullrequestreview-1867588175
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi and thanks for your contribution!

I've some questions to the code, please review them.

Also your current work does not build. You can view full logs of ofborg to see what's going on. For example i see 
```
       error: Package ‘qxmpp-1.5.5’ in /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911104/pkgs/development/libraries/qxmpp/default.nix:48 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-apple-darwin"
```

I would start from defining supported platforms, you can search on search.nixos.org for [qxmpp](https://search.nixos.org/packages?channel=23.11&query=qxmpp) and click source to get supported platforms of this package.

If you get stuck somewhere or something is not clear don't hesitate to ask 🙂
