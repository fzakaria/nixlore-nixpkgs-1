From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: move to pkgs/by-name
Date: Sat, 06 Jul 2024 21:22:56 +0000
Message-ID: <324786.c2211973036@nixpkgs.nixlore.dev>
In-Reply-To: <324786@nixpkgs.nixlore.dev>
References: <324786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324786#issuecomment-2211973036
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aws/aws-cli/issues/8342 likely this.
Looks like a royal mess of patches required for 3.12 support -- thoughts on just pinning this to 3.11 for now?
