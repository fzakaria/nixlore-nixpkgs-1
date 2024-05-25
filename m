From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix intel-clc not taking disabled
Date: Sat, 25 May 2024 12:06:51 +0000
Message-ID: <314461.c2131233283@nixpkgs.nixlore.dev>
In-Reply-To: <314461@nixpkgs.nixlore.dev>
References: <314461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314461#issuecomment-2131233283
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(To work around this downstream in an overlay, you could use `builtins.filter` to filter out Nixpkgs' intel-clc option, and then append your own.)
