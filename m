From: "rossabaker" <rossabaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd thinks RTC is in local TZ, but it appears not to be
Date: Sat, 24 Jan 2026 23:52:47 +0000
Message-ID: <364925.c3795711772@nixpkgs.nixlore.dev>
In-Reply-To: <364925@nixpkgs.nixlore.dev>
References: <364925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364925#issuecomment-3795711772
X-GitHub-Login: rossabaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem with waybar when my time is `America/Indiana/Indianapolis`, but it works if I set it to `America/Indianapolis` or other two-component time zones.
