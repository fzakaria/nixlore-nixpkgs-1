From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-05-31
Date: Mon, 10 Jun 2024 20:21:52 +0000
Message-ID: <316075.c2159215424@nixpkgs.nixlore.dev>
In-Reply-To: <316075@nixpkgs.nixlore.dev>
References: <316075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316075#issuecomment-2159215424
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat would it be OK to push to `staging-next` a `python3.pkgs.matplotlib` version bump? It will trigger ~6700 rebuilds according to the ofborg evaluation at https://github.com/NixOS/nixpkgs/pull/316041 .
