From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron-bin is chronically outdated
Date: Thu, 14 Mar 2024 02:42:10 +0000
Message-ID: <295770.c1996290555@nixpkgs.nixlore.dev>
In-Reply-To: <295770@nixpkgs.nixlore.dev>
References: <295770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295770#issuecomment-1996290555
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should go without saying that we should not be keeping around unmaintained browser runtimes, that have such a large surface area. Getting strong libwebp/libvpx vibes¹²³. 

---

[1] https://video.fosdem.org/2024/h1302/fosdem-2024-1983-remediating-thousands-of-untracked-security-vulnerabilities-in-nixpkgs.av1.webm
[2] https://github.com/NixOS/nixpkgs/issues/254798
[3] https://github.com/NixOS/nixpkgs/issues/258048
