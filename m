From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_code-cursor_0.45.11_=E2=86=92_0.46.8?=
Date: Fri, 21 Mar 2025 18:53:45 +0000
Message-ID: <386176.c2744203467@nixpkgs.nixlore.dev>
In-Reply-To: <386176@nixpkgs.nixlore.dev>
References: <386176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386176#issuecomment-2744203467
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tmm1 Houston, we have a problem: access denied when downloading linux-arm64. Can you check the permissions?
```sh
❯ curl https://downloads.cursor.com/production/82ef0f61c01d079d1b7e5ab04d88499d5af500e3/linux/arm64/Cursor-0.47.8-aarch64.AppImage
<?xml version="1.0" encoding="UTF-8"?>
<Error><Code>AccessDenied</Code><Message>Access Denied</Message><RequestId>Q218ERSDR4TQAZXS</RequestId><HostId>xl7RCLJyGmNW7MnRO3+pWBtTWTio6Vpvd+7KCmGmM+e+Bvs+0tA0xYo3PX/p+2zvwA7w/wcLIjgCVtlvOfI+rc+328C0f/9ZBKtOLWuHoX8=</HostId></Error>%    
```
