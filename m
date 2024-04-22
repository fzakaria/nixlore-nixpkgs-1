From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jami panics when openig video
Date: Mon, 22 Apr 2024 08:22:49 +0000
Message-ID: <305947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305947
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

1. Start `jami`

```
Using Qt runtime version: 6.6.1
"notify server name: Xfce Notify Daemon, vendor: Xfce, version: 0.9.3, spec: 1.2"
"Using locale: en_US"
No migration required
Cannot find dbus interface for screen saver
Main window loaded using OpenGLRhi
Syncing lrc accounts list with the daemon
Qt Quick Layouts: Detected recursive rearrange. Aborting after two iterations.
NetworkManager client initialized, version:  1.44.4 , daemon running: yes , networking enabled: yes
primary network connection: 8b1b4256-a28f-4117-9986-89c19d4f05d8 default:  yes
```

2. Open Settings -> Audio and Video -> Video

    Jami panics with:

```
Creating new FrameObject for id: "camera:///dev/video0"
Added sink: 0x04d9b0a0 to subscribers for id: camera:///dev/video0
Terminated
```

### Expected behavior

The video dialogue window opens.

### Notify maintainers

@linsui 


### Additional information

```
jami --version
Using Qt runtime version: 6.6.1
Jami 20230619.1
```

I observed the same bug with the current unstable version:  20231201.0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305947
