From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem with Plasma 6 on stable
Date: Tue, 12 Nov 2024 22:46:10 +0000
Message-ID: <355546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355546
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Select iso from official site (Plasma 6) and boot from iso. Display Manger will crash
Select iso from official site (Gnome version) during instalation select Plasma version (Plasma 5 is working), Display manager will crash.

Workaround: 
1) Choose Gnome Iso and during instalation select Plasma 5
2) Switch to ustable and rebuild
3) Change related settings from plasma 5 to 6

Please remove Plasma 6 iso from the website and gnome installer. Looks like there is still issue on stable with Plasma 6

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355546
