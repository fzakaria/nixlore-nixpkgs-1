From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-unwrapped: 1.10.1 -> 1.11
Date: Thu, 12 Jun 2025 18:26:51 +0000
Message-ID: <415154.c2967802715@nixpkgs.nixlore.dev>
In-Reply-To: <415154@nixpkgs.nixlore.dev>
References: <415154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415154#issuecomment-2967802715
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing test is the nagbar test.

It measures the screen height before activating it (777px) and after activating it (744px). It expects the height so shrink, but for some reason it does not on aarch64-linux.

I can see the `swaynag` in `ps`, but it is not visible on a screenshot.

aarch64-liinux
![nagbar](https://github.com/user-attachments/assets/9b8a15c3-7b0e-460d-87d7-f64af378fef9)


x86_64-linux
![sway_exit](https://github.com/user-attachments/assets/4bd51228-bf37-44f1-8ce1-06434637b257)
