From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Sun, 18 Aug 2024 00:08:23 +0000
Message-ID: <316975.c2295035997@nixpkgs.nixlore.dev>
In-Reply-To: <316975@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#issuecomment-2295035997
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. IIRC, mine failed to fetch sources. Maybe due to fixed-output derivation caching?

EDIT:

```
error: builder for '/nix/store/h3cjn6yhcjrsy0zys1sc8g57khgrfx7f-source.drv' failed with exit code 1;
       last 8 log lines:
       >
       > trying https://github.com/meumeu/wivrn/archive/v0.18.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/h3cjn6yhcjrsy0zys1sc8g57khgrfx7f-source.drv'.
```
