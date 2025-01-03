From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firebase-tools: enable building on node 22
Date: Fri, 03 Jan 2025 23:56:08 +0000
Message-ID: <370752.c2569945000@nixpkgs.nixlore.dev>
In-Reply-To: <370752@nixpkgs.nixlore.dev>
References: <370752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370752#issuecomment-2569945000
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, why is that override used? I just copied the diff after running `npm update nan` and it didn't add the override part, but still seemed to work.
