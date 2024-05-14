From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hash mismatch in qemu-8.2.3
Date: Tue, 14 May 2024 06:18:05 +0000
Message-ID: <311497.c2109371500@nixpkgs.nixlore.dev>
In-Reply-To: <311497@nixpkgs.nixlore.dev>
References: <311497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311497#issuecomment-2109371500
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, found some context: https://mail.gnu.org/archive/html/qemu-stable/2024-05/msg00025.html. This took a while to break due to aggressive CDN caching, it seems.
