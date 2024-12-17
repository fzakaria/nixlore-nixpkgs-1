From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kde taskbar not working
Date: Tue, 17 Dec 2024 15:13:28 +0000
Message-ID: <365920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365920
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The processes opened on the Taskbar do not appear at all when I use wayland.
So I find it a bit more difficult to keep track of windows or switch between windows.

I last updated 2 weeks ago and this problem was not there.
The problem seems to be only on the wayland side. When I try with X11 this problem is not present.

Something in the last 2 weeks related to kde or wayland must have triggered this.

Nothing has changed on my side.
I am sharing my old flake.lock file and my current flake file

![Screenshot_20241217_180759](https://github.com/user-attachments/assets/18c5b59b-f8a6-46ab-b921-e786bad98904)


[locks.zip](https://github.com/user-attachments/files/18167494/locks.zip)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365920
