From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-documentserver: 8.1.1 -> 8.1.3
Date: Sat, 19 Oct 2024 15:47:40 +0000
Message-ID: <339687.c2423992094@nixpkgs.nixlore.dev>
In-Reply-To: <339687@nixpkgs.nixlore.dev>
References: <339687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339687#issuecomment-2423992094
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium did you test this PR ?
On my side, onlyoffice-docservice just fail to start:
```bash
oct. 19 17:47:22 lavande systemd[1]: Started onlyoffice documentserver.
oct. 19 17:47:22 lavande onlyoffice-wrapper[3587320]: bwrap: Can't mkdir parents for var/www/onlyoffice/documentserver/sdkjs/common/: Permission denied
oct. 19 17:47:22 lavande systemd[1]: onlyoffice-docservice.service: Main process exited, code=exited, status=1/FAILURE
oct. 19 17:47:22 lavande systemd[1]: onlyoffice-docservice.service: Failed with result 'exit-code'.
oct. 19 17:47:23 lavande systemd[1]: onlyoffice-docservice.service: Scheduled restart job, restart counter is at 5.
oct. 19 17:47:23 lavande systemd[1]: onlyoffice-docservice.service: Start request repeated too quickly.
oct. 19 17:47:23 lavande systemd[1]: onlyoffice-docservice.service: Failed with result 'exit-code'.
oct. 19 17:47:23 lavande systemd[1]: Failed to start onlyoffice documentserver.
```
