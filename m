From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [Backport release-23.11] telegram-desktop: 4.14.9 -> 4.16.1
Date: Sun, 07 Apr 2024 18:39:15 +0000
Message-ID: <301616.c2041557791@nixpkgs.nixlore.dev>
In-Reply-To: <301616@nixpkgs.nixlore.dev>
References: <301616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301616#issuecomment-2041557791
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing build is https://hydra.nixos.org/build/255601766/nixlog/1, and the exact problem is `No space left on device`, so a transient error. I think the solution is to ask whoever has the privilege to restart the affected builds?
