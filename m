From: "RamReso" <RamReso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_mavproxy_1.8.70_=E2=86=92_1.8.71?=
Date: Tue, 08 Oct 2024 20:51:23 +0000
Message-ID: <347345.c2400798778@nixpkgs.nixlore.dev>
In-Reply-To: <347345@nixpkgs.nixlore.dev>
References: <347345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347345#issuecomment-2400798778
X-GitHub-Login: RamReso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to update the package by myself with setting version to 1.8.71, but then I get
```
trying https://pypi.io/packages/source/M/MAVProxy/MAVProxy-1.8.71.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   122  100   122    0     0   2304      0 --:--:-- --:--:-- --:--:--  2346
100   277  100   277    0     0   1287      0 --:--:-- --:--:-- --:--:--  1287
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
```

Don't know what the problem is there... older versions work fine. Another way of doing it would be to grep the src from github with
```
  src = fetchurl {
    url = "https://github.com/ArduPilot/${pname}/archive/refs/tags/v${version}.tar.gz";
    hash = "sha256-7LMDKx1HhdU7KXTyIb8Wf7AkWL6EcXXJFE/qSWyHOAY=";
  };
```
but I don't thing this is the right way, therefore I opened this issue.
