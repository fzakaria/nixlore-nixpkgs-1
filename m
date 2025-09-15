From: "suominen" <suominen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvi
Date: Mon, 15 Sep 2025 04:55:21 +0000
Message-ID: <382978.c3290489121@nixpkgs.nixlore.dev>
In-Reply-To: <382978@nixpkgs.nixlore.dev>
References: <382978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382978#issuecomment-3290489121
X-GitHub-Login: suominen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ddz — I think `--enable-widechar` is important to have. It would also be nice to get the recovery files stored in `/var/tmp/vi.recover` like on other systems, and to enable notifications on boot (needs `sendmail`). They definitely should not be in `/tmp` and blown away on reboot.
