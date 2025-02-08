From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/authentik: init
Date: Sat, 08 Feb 2025 13:50:48 +0000
Message-ID: <375509.c2645717080@nixpkgs.nixlore.dev>
In-Reply-To: <375509@nixpkgs.nixlore.dev>
References: <375509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375509#issuecomment-2645717080
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I figured out how to run the test and actually the test was not working. I've now changed the test itself and the locally created database to be connected to via a Unix socket rather than a port and now the test is running.
