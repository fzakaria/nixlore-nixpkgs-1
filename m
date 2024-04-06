From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sssd
Date: Sat, 06 Apr 2024 13:20:47 +0000
Message-ID: <302062.c2041080642@nixpkgs.nixlore.dev>
In-Reply-To: <302062@nixpkgs.nixlore.dev>
References: <302062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302062#issuecomment-2041080642
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sssd 2.9.4 is incompatible with Samba 4.2.0

An option could be to backport a fix commit still unreleased: https://github.com/SSSD/sssd/commit/1bf51929a48b84d62ac54f2a42f17e7fbffe1612
