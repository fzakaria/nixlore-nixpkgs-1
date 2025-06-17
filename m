From: "bstanderline" <bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zabbix.web: PHP errors show on web interface
Date: Tue, 17 Jun 2025 15:16:11 +0000
Message-ID: <417572.c2980785897@nixpkgs.nixlore.dev>
In-Reply-To: <417572@nixpkgs.nixlore.dev>
References: <417572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417572#issuecomment-2980785897
X-GitHub-Login: bstanderline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing that's because 25.05 defaults to PHP 8.4 and the zabbix package set is 6.0 LTS which only supports up to PHP 8.3.
I'll try replicating this in my lab and see if I can put a fix together
