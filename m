From: "snaar" <snaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus-ipmi failes to get local ipmi data
Date: Thu, 04 Jan 2024 16:56:33 +0000
Message-ID: <278720.c1877444641@nixpkgs.nixlore.dev>
In-Reply-To: <278720@nixpkgs.nixlore.dev>
References: <278720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278720#issuecomment-1877444641
X-GitHub-Login: snaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I misremembered, for my current setup I go over network to get ipmi data, so it's not read from local machine and root is not needed. This is even more reason to not have root as default.
