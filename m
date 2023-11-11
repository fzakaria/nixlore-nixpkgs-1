From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshx: init at unstable-2023-11-04
Date: Sat, 11 Nov 2023 13:15:20 +0000
Message-ID: <265822.c1806814599@nixpkgs.nixlore.dev>
In-Reply-To: <265822@nixpkgs.nixlore.dev>
References: <265822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265822#issuecomment-1806814599
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it would be a good idea to separate the server and client binaries into their own outputs, so users don't have to download the server if they only want to use the client and vice-versa?
