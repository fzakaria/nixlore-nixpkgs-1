From: "ophestra" <ophestra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix broken tarball URLs
Date: Fri, 29 Nov 2024 17:06:52 +0000
Message-ID: <360157.c2508166435@nixpkgs.nixlore.dev>
In-Reply-To: <360157@nixpkgs.nixlore.dev>
References: <360157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360157#issuecomment-2508166435
X-GitHub-Login: ophestra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The directory structure looks quite different. Is this a mirror or something else?

Some files under https://www.samba.org/ftp/ are no longer available, like the samba tarball itself, and are instead available under https://download.samba.org/ with the same path, while other files remain the same. I ran into this when building NixOS without substituters.
