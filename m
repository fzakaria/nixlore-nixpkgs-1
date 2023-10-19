From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python-cryptography fails to cross compile for armv7l
Date: Thu, 19 Oct 2023 17:04:06 +0000
Message-ID: <262073.c1771389351@nixpkgs.nixlore.dev>
In-Reply-To: <262073@nixpkgs.nixlore.dev>
References: <262073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262073#issuecomment-1771389351
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The include directory for python looks suspicious. I tried setting `PYO3_CROSS_INCLUDE_DIR` in the setup hook but that doesn't seem to make a difference.
