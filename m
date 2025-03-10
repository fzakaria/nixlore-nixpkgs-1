From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot/systemd: enable tracefs
Date: Mon, 10 Mar 2025 17:18:32 +0000
Message-ID: <388751.c2711303576@nixpkgs.nixlore.dev>
In-Reply-To: <388751@nixpkgs.nixlore.dev>
References: <388751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388751#issuecomment-2711303576
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`debugfs` is disabled by default (for good reasons) on hardened kernels. We can also turn it off by passing kernel parameter `debugfs=off`.
