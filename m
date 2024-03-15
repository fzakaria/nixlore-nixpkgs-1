From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `networking.resolvconf.useLocalResolver`: add `::1` as nameserver as well
Date: Fri, 15 Mar 2024 13:37:58 +0000
Message-ID: <295802.c1999685077@nixpkgs.nixlore.dev>
In-Reply-To: <295802@nixpkgs.nixlore.dev>
References: <295802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295802#issuecomment-1999685077
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not too familiar with dns resolver things.  Do you know what would happen if both `::1` and `127.0.0.1` are set and only one server responds? And my I ask what your reason for wanting to have this is? Kernel that only have IPv6 support compiled?
