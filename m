From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: default kTLS to on, disable sendfile when http2 is used to avoid performance regressions
Date: Thu, 04 Jul 2024 13:20:12 +0000
Message-ID: <309392.c2208976549@nixpkgs.nixlore.dev>
In-Reply-To: <309392@nixpkgs.nixlore.dev>
References: <309392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309392#issuecomment-2208976549
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note, that when using sendfile, the download speed of files via the HTTP/2 protocol decreases.
