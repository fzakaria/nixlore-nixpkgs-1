From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [systemd-boot] Support non-standard console modes other than "2"
Date: Fri, 23 Aug 2024 20:48:01 +0000
Message-ID: <336842.c2307789923@nixpkgs.nixlore.dev>
In-Reply-To: <336842@nixpkgs.nixlore.dev>
References: <336842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336842#issuecomment-2307789923
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: the UEFI Shell command `mode` can be used to print all supported console modes that are supported. [[1]](https://uefi.org/sites/default/files/resources/UEFI_Shell_2_2.pdf#page=192)

---

there is also another PR already #332239
