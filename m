From: "notbenj" <notbenj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenLinkHub: Unable to run as service or in general
Date: Sun, 21 Sep 2025 10:18:27 +0000
Message-ID: <424725.c3315898877@nixpkgs.nixlore.dev>
In-Reply-To: <424725@nixpkgs.nixlore.dev>
References: <424725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424725#issuecomment-3315898877
X-GitHub-Login: notbenj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also can't use this package.

When I execute `OpenLinkHub`, I get the following result:
```
"error":"open /home/{user}/stdout.log: permission denied","level":"warning","msg":"Failed to log to file, using default stderr","time":"2025-09-21T12:15:52+02:00"}
{"file":"/home/{user}/dashboard.json","level":"info","msg":"Dashboard file is found, checking for any upgrade...","time":"2025-09-21T12:15:52+02:00"}
{"file":"/home/{user}/dashboard.json","level":"info","msg":"Nothing to upgrade.","time":"2025-09-21T12:15:52+02:00"}
{"file":"/home/{user}/database/scheduler.json","level":"info","msg":"Scheduler file is missing, creating initial one.","time":"2025-09-21T12:15:52+02:00"}
{"file":"/home/{user}/database/scheduler.json","level":"info","msg":"Scheduler file is created.","time":"2025-09-21T12:15:52+02:00"}
panic: open /home/{user}/database/rgb.json: no such file or directory

goroutine 1 [running]:
OpenLinkHub/src/rgb.Init()
	OpenLinkHub/src/rgb/rgb.go:87 +0x158
OpenLinkHub/src/controller.Start()
	OpenLinkHub/src/controller/controller.go:31 +0x5e
main.main()
	OpenLinkHub/main.go:26 +0x1f
```

When I execute `sudo OpenLinkHub`, I get the following result:
```
panic: open /home/{user}/database/rgb.json: no such file or directory

goroutine 1 [running]:
OpenLinkHub/src/rgb.Init()
	OpenLinkHub/src/rgb/rgb.go:87 +0x158
OpenLinkHub/src/controller.Start()
	OpenLinkHub/src/controller/controller.go:31 +0x5e
main.main()
	OpenLinkHub/main.go:26 +0x1f
```
