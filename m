From: "dmgedgoods" <dmgedgoods@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tts: unable to specify torch with cuda
Date: Fri, 20 Jun 2025 17:19:14 +0000
Message-ID: <409971.c2992323721@nixpkgs.nixlore.dev>
In-Reply-To: <409971@nixpkgs.nixlore.dev>
References: <409971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409971#issuecomment-2992323721
X-GitHub-Login: dmgedgoods
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently having a similar issue with NCCL build for torchWithCuda. 25.05 seems to be the culprit. I am falling back on CPU processing which is sub-optimal.
