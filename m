From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: restrict access to dmesg
Date: Thu, 28 Nov 2024 10:43:48 +0000
Message-ID: <316161.c2505807724@nixpkgs.nixlore.dev>
In-Reply-To: <316161@nixpkgs.nixlore.dev>
References: <316161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316161#issuecomment-2505807724
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with this change, but doesn't this mean we also need to do something about `journalctl -k` as an unprivileged user?
