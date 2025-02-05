From: "alama" <alama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: 2.2.13 -> 2.2.15
Date: Wed, 05 Feb 2025 16:11:26 +0000
Message-ID: <378330.c2637376624@nixpkgs.nixlore.dev>
In-Reply-To: <378330@nixpkgs.nixlore.dev>
References: <378330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378330#issuecomment-2637376624
X-GitHub-Login: alama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still crashes for me with https://git.do.srb2.org/STJr/SRB2/-/merge_requests/2275 and `-noipv4`
> 
> Backtrace

Odd, I thought I fixed that in [0fe8c7a57afa84fba92772b22cf42025ddd18b07](https://git.do.srb2.org/STJr/SRB2/-/merge_requests/2275/diffs?commit_id=0fe8c7a57afa84fba92772b22cf42025ddd18b07)

a bug that shows up if there no IPv4 AND IPv6 sockets and try to send netgame packets for the masterserver list menu
