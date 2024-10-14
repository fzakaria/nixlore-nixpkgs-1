From: "lutzberger" <lutzberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umdoc
Date: Mon, 14 Oct 2024 06:04:32 +0000
Message-ID: <348445.c2410067964@nixpkgs.nixlore.dev>
In-Reply-To: <348445@nixpkgs.nixlore.dev>
References: <348445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348445#issuecomment-2410067964
X-GitHub-Login: lutzberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are still some problems known:
1) I only mangaged to come forwared uslin latex full, I did not succeed using smaller latex elements.
2) I truncated file, with head command, maybe there is a better way
3) I get many errors like Overfull \hbox (3.4pt too wide) in paragraph at lines 631--632
[] [][][]

Overfull \hbox (3.4pt too wide) in paragraph at lines 653--654
[] [][][]
But when I build umdoc on local linux machine sues Enterprise Linux, the build proceeds. Need help here.
