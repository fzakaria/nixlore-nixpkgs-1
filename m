From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gprename: init at 20230429
Date: Fri, 12 Jan 2024 21:07:32 +0000
Message-ID: <277935.c1889950031@nixpkgs.nixlore.dev>
In-Reply-To: <277935@nixpkgs.nixlore.dev>
References: <277935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277935#issuecomment-1889950031
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to agree with ofborg here - I can't fetch it from sourceforge. Is there a better mirror?

```
error: builder for '/nix/store/yv66x1rjr8axiww9bg046g4qxr5z4snw-source.drv' failed with exit code 1;
       last 10 log lines:
       >   0   154    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       >
       > trying https://osdn.dl.sourceforge.net/sourceforge/projects/gprename/files/gprename/20230429/gprename-20230429.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100   162  100   162    0     0    265      0 --:--:-- --:--:-- --:--:--   265
       >   0   154    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
```
