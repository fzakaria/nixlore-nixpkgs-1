From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stereotool: init at 10.21
Date: Sat, 24 Feb 2024 04:55:58 +0000
Message-ID: <288992.r1899216102@nixpkgs.nixlore.dev>
In-Reply-To: <288992@nixpkgs.nixlore.dev>
References: <288992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288992#pullrequestreview-1899216102
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/rkp7bihdqixzvxk8gb1ssahbzzv35ygi-stereo-tool-icon.png.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://download.thimeo.com/stereo_tool_logo_1021.png
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   196    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download stereo-tool-icon.png from any mirror
       For full logs, run 'nix log /nix/store/rkp7bihdqixzvxk8gb1ssahbzzv35ygi-stereo-tool-icon.png.drv'.
```
