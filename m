From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: live555
Date: Fri, 01 Mar 2024 16:53:58 +0000
Message-ID: <280885.c1973537492@nixpkgs.nixlore.dev>
In-Reply-To: <280885@nixpkgs.nixlore.dev>
References: <280885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280885#issuecomment-1973537492
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@endgame It seems like that SlackBuilds archive is missing versions after `live.2021.05.03.tar.gz`, was this always the case? The build is failing with this error:
```
trying https://osdn.dl.sourceforge.net/sourceforge/slackbuildsdirectlinks/live.2024.02.23.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   162  100   162    0     0    517      0 --:--:-- --:--:-- --:--:--   517
  0   154    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download live.2024.02.23.tar.gz from any mirror
```
