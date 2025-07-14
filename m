From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: spamassassin
Date: Mon, 14 Jul 2025 10:54:29 +0000
Message-ID: <401737.c3068970724@nixpkgs.nixlore.dev>
In-Reply-To: <401737@nixpkgs.nixlore.dev>
References: <401737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401737#issuecomment-3068970724
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try building with --keep-failed, and then find and upload
log/spamd_ssl.yQJNWx/d.spamd_ssl/out.0 in the build directory?
