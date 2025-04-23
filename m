From: "sungmin-park" <sungmin-park@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter329: Unable to build apk
Date: Wed, 23 Apr 2025 10:22:53 +0000
Message-ID: <395096.c2823819547@nixpkgs.nixlore.dev>
In-Reply-To: <395096@nixpkgs.nixlore.dev>
References: <395096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395096#issuecomment-2823819547
X-GitHub-Login: sungmin-park
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@sungmin-park](https://github.com/sungmin-park) How are you applying this workaround? Nix store is read only and I can't edit the permissions for it.
@dasanibroto 

With sudo, and It's not recommended.

`sudo chmod o+w /nix/store/3mjrbrhg2xcyamx0a85hfc6ymznhwzgs-flutter-wrapped-3.29.2-sdk-links/packages/flutter_tools/gradle/.gradle`
