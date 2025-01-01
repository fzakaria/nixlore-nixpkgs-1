From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Peertube: yt-dlp results in (code=killed, signal=SYS)
Date: Wed, 01 Jan 2025 20:08:30 +0000
Message-ID: <370027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370027
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Peertube has a buiilt in mechanism of utilising yt-dlp software to download videos from youtube to local peertube instance.

Unfortunately in current nixos package such a download is beeing killed by systemd, probably because of too tight systemd service restrictions. 

## Steps To Reproduce

enable http download, try to download

```
http = {
    enabled = true;
}
```

## Notify maintainers

I do realise you are not maintainers but probably you can advise which parameteres must be tuned: @Izorkin @liberodark 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370027
