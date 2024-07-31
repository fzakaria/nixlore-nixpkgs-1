From: "decromo" <decromo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: opening links does't work for Firefox in Wayland.
Date: Wed, 31 Jul 2024 15:21:52 +0000
Message-ID: <330916.c2260781383@nixpkgs.nixlore.dev>
In-Reply-To: <330916@nixpkgs.nixlore.dev>
References: <330916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330916#issuecomment-2260781383
X-GitHub-Login: decromo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shortly after my previous reply, I learned about the `xdg.portal.xdgOpenUsePortal` option from an unrelated issue; setting it to true and after a quick reboot the issue is no longer present!

I'm not quite sure I understand the implications of setting that option, but I'm closing this issue as it's resolved. Thanks to everybody for the directions.
