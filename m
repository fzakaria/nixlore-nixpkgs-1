From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: live555
Date: Fri, 01 Mar 2024 21:47:12 +0000
Message-ID: <280885.c1973970369@nixpkgs.nixlore.dev>
In-Reply-To: <280885@nixpkgs.nixlore.dev>
References: <280885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280885#issuecomment-1973970369
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I have
```
error: builder for '/nix/store/008zj5vhvmriw8ja1c6jfzdc8h8gasw6-live.2024.02.23.tar.gz.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying http://www.live555.com/liveMedia/public/live.2024.02.23.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   196    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download live.2024.02.23.tar.gz from any mirror
       For full logs, run 'nix log /nix/store/008zj5vhvmriw8ja1c6jfzdc8h8gasw6-live.2024.02.23.tar.gz.drv'.

```
