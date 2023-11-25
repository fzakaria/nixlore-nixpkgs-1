From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Skip `sqlite3_bind_bug68849.phpt` php unit test on i686 linux
Date: Sat, 25 Nov 2023 14:26:33 +0000
Message-ID: <269897.r1749196908@nixpkgs.nixlore.dev>
In-Reply-To: <269897@nixpkgs.nixlore.dev>
References: <269897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269897#pullrequestreview-1749196908
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Thanks for your contribution.

Got a simple remark... Wouldn't it be shorter to add a `rm <path-to-the-test-file>` in a phase instead of a patch ?
