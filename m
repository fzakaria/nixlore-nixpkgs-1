From: "DADA30000" <DADA30000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btop: Doesn't properly show fractional part of memory usage of processes
Date: Sun, 08 Jun 2025 16:15:25 +0000
Message-ID: <414830.c2954158353@nixpkgs.nixlore.dev>
In-Reply-To: <414830@nixpkgs.nixlore.dev>
References: <414830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414830#issuecomment-2954158353
X-GitHub-Login: DADA30000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if this is some sort of locale or unit issue. Your screenshot shows commas instead of periods being used for decimal separation.

ah wait, no, it's locale issue, removing LANG before running btop fixes this issue
my LANG=ru_RU.UTF-8
