From: "StefanoDeVuono" <StefanoDeVuono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-zmq: 1.3.0 -> 3.1.0
Date: Thu, 01 May 2025 08:24:10 +0000
Message-ID: <389393.c2844368943@nixpkgs.nixlore.dev>
In-Reply-To: <389393@nixpkgs.nixlore.dev>
References: <389393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389393#issuecomment-2844368943
X-GitHub-Login: StefanoDeVuono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're quite right. I started this because I wanted to run xeus-octave, which requires xeus 5 and xeus-zmq 3. However, xeus-cling requires xeus < 2. So depending on which kernel people want, they may need different versions of xeus and xeus-zmq. (By the way, xeus-cling looks a little stale.)
