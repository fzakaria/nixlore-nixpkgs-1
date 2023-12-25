From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sudo systemctl edit` uses GNU `nano`
Date: Mon, 25 Dec 2023 22:19:54 +0000
Message-ID: <276778.c1869135189@nixpkgs.nixlore.dev>
In-Reply-To: <276778@nixpkgs.nixlore.dev>
References: <276778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276778#issuecomment-1869135189
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The behaviour you see is also consistent with the manpages, see https://www.mankier.com/1/systemctl#Environment-%24SYSTEMD_EDITOR:

> If neither $SYSTEMD_EDITOR nor $EDITOR nor $VISUAL are present or if it is set to an empty string or if their execution failed, systemctl will try to execute well known editors in this order: editor(1), [nano(1)](https://www.mankier.com/1/nano), [vim(1)](https://www.mankier.com/1/vim), [vi(1)](https://www.mankier.com/1/vim).
