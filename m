From: "snaar" <snaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus-ipmi failes to get local ipmi data
Date: Thu, 04 Jan 2024 16:47:25 +0000
Message-ID: <278720.c1877431260@nixpkgs.nixlore.dev>
In-Reply-To: <278720@nixpkgs.nixlore.dev>
References: <278720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278720#issuecomment-1877431260
X-GitHub-Login: snaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was hesitant to make it run as root by default for everyone, since I feel like as user you need do be explicitly aware that you are doing something like that. Maybe it could have been documented better, but otherwise I'm not sure it's good idea to have it "quietly" run as root for everyone.
