From: "AshleyYakeley" <AshleyYakeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot add MATE System Monitor applet (mate-multiload-applet) to panel
Date: Thu, 30 Nov 2023 23:49:23 +0000
Message-ID: <271315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271315
X-GitHub-Login: AshleyYakeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In MATE, attempting to add the System Monitor applet (mate-multiload-applet) to a panel causes a "quit unexpectedly" message.

### Steps To Reproduce
1. Install MATE
2. Right-click on a panel, select "Add to Panel..."
3. Select "System Monitor"
4. Click "Add"

Result: Message pops up, "System Monitor has quit unexpectedly"
Expected: System Monitor to be added to panel

### Workaround
If I run the applet executable directly in a console window, then I can successfully add the applet to a panel.
```
/nix/store/cmc25fcm6f49bwq54mgc09c193wwki27-mate-applets-1.26.1/libexec/mate-multiload-applet
```

### Notify maintainers

@bobby285271 
@johannesloetzsch 
@romildo

### Metadata
```console
[chalice:~]$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 23.11 (Tapir), 23.11.20231128.7c4c205`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - channels(ashley): `""`
 - nixpkgs: `not found`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271315
