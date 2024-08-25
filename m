From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kerberos_server: add the "get-keys" ACL permission
Date: Sun, 25 Aug 2024 18:58:12 +0000
Message-ID: <337306.c2308958081@nixpkgs.nixlore.dev>
In-Reply-To: <337306@nixpkgs.nixlore.dev>
References: <337306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337306#issuecomment-2308958081
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kadm5.acl(5) says \* is the same as x, can you not write \*e? But x seems to be the preferred option from how the man page is written, anyway.
