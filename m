From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan5: remove deprecated SYSFS udev rule
Date: Wed, 14 May 2025 05:06:52 +0000
Message-ID: <332311.c2878690545@nixpkgs.nixlore.dev>
In-Reply-To: <332311@nixpkgs.nixlore.dev>
References: <332311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332311#issuecomment-2878690545
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mattchrist: Would you mind renovating this? I think the `udevadm verify` executed during udev rule build started failing from the SYSFS rule, so it'd be nice to get this merged…
