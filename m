From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: Endless loading / service not responding after some usage
Date: Mon, 14 Jul 2025 01:50:35 +0000
Message-ID: <419274.c3067518253@nixpkgs.nixlore.dev>
In-Reply-To: <419274@nixpkgs.nixlore.dev>
References: <419274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419274#issuecomment-3067518253
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It hung again and I forced the `worker-1` process to dump core with `kill -QUIT`: https://gist.github.com/solson/ed8848ae2687077ad44ff5c9e5f04ad8 (stack traces begin at line 217).

I don't know enough about Paperless or granian to know whether these stacktraces are interesting.
