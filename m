From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saunafs: 4.8.1 -> 4.11.0
Date: Tue, 10 Jun 2025 15:02:03 +0000
Message-ID: <415352.c2959609231@nixpkgs.nixlore.dev>
In-Reply-To: <415352@nixpkgs.nixlore.dev>
References: <415352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415352#issuecomment-2959609231
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @markuskowa shouldn't this be backported to 25.05 and 24.11?
> 
> [4.10](https://github.com/leil-io/saunafs/releases/tag/v4.10.0) fixes “some major bugs,” to quote the upstream changelog, to say nothing of the numerous minor bugs fixed overall.

I think we can back port it to 25.05, but I would not back port it to 24.11 (this is still on 4.5.1), unless some really wants a back port to 24.11.
