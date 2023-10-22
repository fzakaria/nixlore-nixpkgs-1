From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: esphome: bwrap: Can't read /proc/sys/kernel/overflowuid: No such file or directory
Date: Sun, 22 Oct 2023 05:52:13 +0000
Message-ID: <262674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262674
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to build something with esphome:
bwrap: Can't read /proc/sys/kernel/overflowuid: No such file or directory

### Steps To Reproduce
Enabled esphome.
Try to build something.

### Expected behavior
That it doesn't fail.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/1788114/afe2872c-d907-473b-9589-8f5b962af368)

### Additional context
 `ProcSubset`  in serviceConfig should  be set  to  the default value "all" instead of  "pid".

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262674
