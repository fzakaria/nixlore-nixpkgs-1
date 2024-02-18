From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myrescue: init at 0.9.8
Date: Sun, 18 Feb 2024 08:47:09 +0000
Message-ID: <289546.c1951031037@nixpkgs.nixlore.dev>
In-Reply-To: <289546@nixpkgs.nixlore.dev>
References: <289546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289546#issuecomment-1951031037
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The myrescue package fails to build on darwin due to: `myrescue.c:47:10: fatal error: 'linux/usbdevice_fs.h' file not found`. This seems to suggest that this package might be linux specific? Is that so, @D3vil0p3r?
