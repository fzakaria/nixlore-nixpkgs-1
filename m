From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Mon, 22 Apr 2024 22:41:43 +0000
Message-ID: <304943.c2071069851@nixpkgs.nixlore.dev>
In-Reply-To: <304943@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#issuecomment-2071069851
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nyabinary steamcmd download is working for me on current commit
> 
> ![image](https://private-user-images.githubusercontent.com/19894025/324627553-e68a166b-126f-46e4-a88d-27f5c8eef2ca.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MTM4MjUwNTIsIm5iZiI6MTcxMzgyNDc1MiwicGF0aCI6Ii8xOTg5NDAyNS8zMjQ2Mjc1NTMtZTY4YTE2NmItMTI2Zi00NmU0LWE4OGQtMjdmNWM4ZWVmMmNhLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDA0MjIlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwNDIyVDIyMjU1MlomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWIxNmM1MmQzMWYzMTE3MGRmNmM4YmZkMDFmZDQxZjg1Y2M5MGUzZGUwN2Q5YTFkYTQ2MTc4MTBhNzNiMDdlYTAmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.3KnCpcwXUM0KHiOxpRLjxkP0l-93Z1TdiQYRJ-SoURw)

Would it be possible to upstream some patches? (Since upstream doesn't want to support something that changes the app that much) 
Also it uh crashed:
![image](https://github.com/NixOS/nixpkgs/assets/97130632/007b3e80-2cad-4f25-9810-b21b1c11b919)

```
Traceback (most recent call last):
  File "/nix/store/wc7naslg3lrndynvldgspxks1sipfvp4-rimsort-0-unstable-2024-04-20/lib/python3.11/site-packages/app/windows/runner_panel.py", line 147, in eventFilter
    if event.type() == QEvent.KeyPress and event.key() == Qt.Key_Escape:
                                           ^^^^^^^^^
AttributeError: 'PySide6.QtCore.QEvent' object has no attribute 'key'
```
[RimSort.log](https://github.com/NixOS/nixpkgs/files/15069209/RimSort.log)
