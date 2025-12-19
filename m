From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpclient refers to /usr/bin/gpservice
Date: Fri, 19 Dec 2025 01:22:46 +0000
Message-ID: <350111.c3673026091@nixpkgs.nixlore.dev>
In-Reply-To: <350111@nixpkgs.nixlore.dev>
References: <350111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350111#issuecomment-3673026091
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has this been resolved? I'm still getting the `Error accessing /usr/bin/gpservice: No such file or directory` when trying to launch `gpclient launch-gui` in NixOS


```
[nix-shell:~]$ gpclient launch-gui
[2025-12-19T01:17:57Z INFO  gpclient::cli] gpclient started: 2.4.1 (2025-11-28)
[2025-12-19T01:17:57Z INFO  gpclient::launch_gui] Log file: /home/yeshey/.local/share/gpclient/gpclient.log
[2025-12-19T01:17:57Z INFO  gpclient::launch_gui] Service exited with status: exit status: 127

[nix-shell:~]$ cat /home/yeshey/.local/share/gpclient/gpclient.log
Error accessing /usr/bin/gpservice: No such file or directory
```
