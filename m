From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sillytavern: init at 1.11.5
Date: Fri, 05 Apr 2024 23:56:46 +0000
Message-ID: <287908.c2040797126@nixpkgs.nixlore.dev>
In-Reply-To: <287908@nixpkgs.nixlore.dev>
References: <287908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287908#issuecomment-2040797126
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @vikanezrimaya , when I said it was working I didn't test your whole suggestion, here is the output with all your suggestion, just like I had before doing the copies:

```bash
Fuse mounting of /home/aikoo7/.config/sillytavern/optdiff and /nix/store/rjzqyswwjyccph0bbxd6izg9p3pq6r69-sillytavern-1.11.5/bin/../share/sillytavern to /home/aikoo7/.config/sillytavern/opt
If automatic unmounting fails, run this command:
fusermount -zu /home/aikoo7/.config/sillytavern/opt
Creating /home/aikoo7/.config/sillytavern/optdiff/public/user/images/
Creating /home/aikoo7/.config/sillytavern/optdiff/default/
Entering SillyTavern...
Starting SillyTavern...
Running from source
SillyTavern 1.11.5
Generating thumbnails cache. Please wait...
Done! Generated: 23 preview images
Content check failed Error: EACCES: permission denied, copyfile '/home/aikoo7/.config/sillytavern/opt/default/content/default_Seraphina.png' -> '/home/aikoo7/.config/sillytavern/opt/public/characters/default_Seraphina.png'
    at copyFileSync (node:fs:3029:11)
    at copyFile (node:internal/fs/cp/cp-sync:220:3)
    at onFile (node:internal/fs/cp/cp-sync:200:25)
    at getStats (node:internal/fs/cp/cp-sync:170:12)
    at checkParentDir (node:internal/fs/cp/cp-sync:150:10)
    at cpSyncFn (node:internal/fs/cp/cp-sync:61:10)
    at Object.cpSync (node:fs:3071:3)
    at Object.checkForNewContent (/home/aikoo7/.config/sillytavern/opt/src/endpoints/content-manager.js:126:16)
    at Server.setupTasks (/home/aikoo7/.config/sillytavern/opt/server.js:621:20) {
  errno: -13,
  code: 'EACCES',
  syscall: 'copyfile',
  path: '/home/aikoo7/.config/sillytavern/opt/default/content/default_Seraphina.png',
  dest: '/home/aikoo7/.config/sillytavern/opt/public/characters/default_Seraphina.png'
}
Collecting and creating stats...
Launching...
SillyTavern is listening on: http://127.0.0.1:8000/
Stats (re)created and saved to file.
```
