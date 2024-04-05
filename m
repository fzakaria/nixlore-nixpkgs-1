From: "mobsenpai" <mobsenpai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [wofi-emoji] line 5: wtype: command not found
Date: Fri, 05 Apr 2024 18:58:16 +0000
Message-ID: <301907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301907
X-GitHub-Login: mobsenpai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the `wofi-emoji` package does not work without the `wtype` package installed, even if `wl-clipboard` is already installed. It would be helpful if `wtype` was a dependency that gets installed with the `wofi-emoji` package, to avoid this issue for other users.

Could we consider making `wtype` a dependency for `wofi-emoji`? This would ensure that users have all the necessary components to use the package without encountering any issues.

Thank you for your attention to this matter.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301907
