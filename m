From: "simaotwx" <simaotwx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: missing systemd-sysupdated service
Date: Fri, 27 Jun 2025 11:43:36 +0000
Message-ID: <420485.c3012719196@nixpkgs.nixlore.dev>
In-Reply-To: <420485@nixpkgs.nixlore.dev>
References: <420485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420485#issuecomment-3012719196
X-GitHub-Login: simaotwx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the relevant build file:
https://github.com/systemd/systemd/blob/v257-stable/src/sysupdate/meson.build

It shows that ENABLE_SYSUPDATED needs to be specified.
