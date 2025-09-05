From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Fri, 05 Sep 2025 17:14:35 +0000
Message-ID: <371556.c3259181097@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-3259181097
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the 1.2.5 early access deb binary[^1] and it seems the deps has updated: 

```bash
$ grep -r "libsoup-2" ./bin/wifiman-desktop
$ grep -r "libsoup" ./bin/wifiman-desktop 
Binary file ./bin/wifiman-desktop matches
$ grep -r "libsoup-3" ./bin/wifiman-desktop
Binary file ./bin/wifiman-desktop matches
```

However, we probably can't use this updated EA binary for now...

[^1]: https://desktop.ea.wifiman.com/wifiman-desktop-1.2.5-amd64.deb
