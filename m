From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gnunet{-gtk}: 0.23.1 -> 0.24.0
Date: Thu, 27 Mar 2025 12:35:23 +0000
Message-ID: <393685.c2757887460@nixpkgs.nixlore.dev>
In-Reply-To: <393685@nixpkgs.nixlore.dev>
References: <393685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393685#issuecomment-2757887460
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this doesn't build on aarch64 because it couldn't connect to the repo to fetch the source (see [logs](https://github.com/eljamm/nixpkgs-reviewing-workspace/actions/runs/14106371113/job/39513777966#step:7:1305)) which I've encountered earlier when updating the hashes. So rerunning them would probably work.
