From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `msfconsole` of `metasploit` reported undefined method
Date: Sun, 10 Dec 2023 17:49:31 +0000
Message-ID: <273306.c1849032799@nixpkgs.nixlore.dev>
In-Reply-To: <273306@nixpkgs.nixlore.dev>
References: <273306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273306#issuecomment-1849032799
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that I kept `mini_portile2` for `sqlite3` in the update from 6.3.44 to 6.3.45.
