From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slack: 4.38.125 -> 4.39.90
Date: Sat, 27 Jul 2024 16:20:47 +0000
Message-ID: <329370.c2254191691@nixpkgs.nixlore.dev>
In-Reply-To: <329370@nixpkgs.nixlore.dev>
References: <329370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329370#issuecomment-2254191691
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 329370` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- slack
```
slack-desktop-4.39.90-amd64.deb> trying https://downloads.slack-edge.com/releases/linux/4.39.90/prod/x64/slack-desktop-4.39.90-amd64.deb
slack-desktop-4.39.90-amd64.deb>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
slack-desktop-4.39.90-amd64.deb>                                  Dload  Upload   Total   Spent    Left  Speed
slack-desktop-4.39.90-amd64.deb>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
slack-desktop-4.39.90-amd64.deb> curl: (22) The requested URL returned error: 403
slack-desktop-4.39.90-amd64.deb> error: cannot download slack-desktop-4.39.90-amd64.deb from any mirror
```
