From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-open issue: hyperlinks in 3rd party applications not correctly loading in default browser
Date: Tue, 27 Aug 2024 11:19:05 +0000
Message-ID: <337686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337686
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I click any hyperlink in third party applications such as thunderbird, discord or even spotify, the default browser will load, but the URL will not load the hyperlinks address. Depending on the browser, it will either download a file or load the page you see in the screenshot I provided with a non-recognizable URL.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Click hyperlink in third party application such as thunderbird
2. Check browser

### Expected behavior
Default browser should open the URL I clicked

### Screenshots
![image](https://github.com/user-attachments/assets/c13469a3-c704-4f80-b786-0c9fd111ca35)

### Additional context
I suspect since editing application icons using  `xdg.desktop.entries` with `home-manager` is when this issue started occurring. I highlight this because when I copied my config file to my laptop with the same setup, the issue persisted there as well on a clean installation. So, it must have something to do with my config, and the only tinkering I have done in my config is `xdg.desktop.entries` and `xdg.autostart` entries.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337686
