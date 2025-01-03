From: "rthalley" <rthalley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dnspython: disable network
Date: Fri, 03 Jan 2025 21:44:07 +0000
Message-ID: <357254.c2569857498@nixpkgs.nixlore.dev>
In-Reply-To: <357254@nixpkgs.nixlore.dev>
References: <357254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357254#issuecomment-2569857498
X-GitHub-Login: rthalley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Late to this discussion, but I agree with the solution :)    We plan to eliminate the use of live testing by default over time in dnspython, as our "only use loopback" testing tools are now powerful enough for all our use cases.
