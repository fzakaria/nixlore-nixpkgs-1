From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg > 6.0 should have oneVPL enabled
Date: Thu, 06 Jun 2024 17:01:46 +0000
Message-ID: <303074.c2152998763@nixpkgs.nixlore.dev>
In-Reply-To: <303074@nixpkgs.nixlore.dev>
References: <303074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303074#issuecomment-2152998763
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natto1784 as explained earlier, that would imply disabling support for older iGPUs which are still quite common. We cannot do that. Overriding ffmpeg system-wide is not feasible for most users.

With https://github.com/NixOS/nixpkgs/pull/315425 you should at least be able to use intel-media-sdk via VPL though. Could you try that? I'm also not really sure what exactly it is that you want to achieve using oneVPL that you couldn't achieve using libva.

Until it is possible to enable VPL and intel-media-sdk at the same time in ffmpeg, I'd consider this issue to be resolved. This issue is not actionable on our side.
