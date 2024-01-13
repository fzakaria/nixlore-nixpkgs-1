From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Keyd application mapping
Date: Sat, 13 Jan 2024 11:46:25 +0000
Message-ID: <279348.r1819978740@nixpkgs.nixlore.dev>
In-Reply-To: <279348@nixpkgs.nixlore.dev>
References: <279348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279348#pullrequestreview-1819978740
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how to test this without rebuilding my entire system (probably vm will help), and I can't do this right now. In general I think it would be a good idea to write a simple test (as I wrote for keyd) that just checks if the service is running + simple mapping. This way we are protected from regressions and it is easy to know if a new update of keyd package works. So I advise you to write something like this for application mapper. Otherwise, you need to check manually every time you change some parameter.
