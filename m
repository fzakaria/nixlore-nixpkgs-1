From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MozillaVPN cannot connect - segmentation fault
Date: Sun, 13 Oct 2024 18:59:30 +0000
Message-ID: <348286.c2409087320@nixpkgs.nixlore.dev>
In-Reply-To: <348286@nixpkgs.nixlore.dev>
References: <348286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348286#issuecomment-2409087320
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have any additional information? Try `coredumpctl info`, `journalctl -u mozillavpn`, and `cat /var/log/mozillavpn.log`, for a start.
