From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: smartgithg (again...)
Date: Thu, 03 Apr 2025 22:10:09 +0000
Message-ID: <395874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395874
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jraygauthier 

```
trying https://www.syntevo.com/downloads/smartgit/smartgit-linux-23_1_3.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100    92  100    92    0     0   2060      0 --:--:-- --:--:-- --:--:--  2090
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download smartgit-linux-23_1_3.tar.gz from any mirror
error: builder for '/nix/store/3w743qr7gbvq83bd8265yfqrxb41mssm-smartgit-linux-23_1_3.tar.gz.drv' failed with exit code 1;
       last 8 log lines:
       >
       > trying https://www.syntevo.com/downloads/smartgit/smartgit-linux-23_1_3.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100    92  100    92    0     0   2060      0 --:--:-- --:--:-- --:--:--  2090
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download smartgit-linux-23_1_3.tar.gz from any mirror
       For full logs, run 'nix-store -l /nix/store/3w743qr7gbvq83bd8265yfqrxb41mssm-smartgit-linux-23_1_3.tar.gz.drv'.
```

Seems like syntevo did remove the 'old' version of smartgit from their mirrors again... See #225278

https://github.com/NixOS/nixpkgs/blob/44a69ed688786e98a101f02b712c313f1ade37ab/pkgs/by-name/sm/smartgithg/package.nix#L104

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395874
