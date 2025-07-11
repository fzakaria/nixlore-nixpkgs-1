From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: specify that mebibytes are used when it's ambiguous
Date: Fri, 11 Jul 2025 12:12:21 +0000
Message-ID: <424169.c3062063695@nixpkgs.nixlore.dev>
In-Reply-To: <424169@nixpkgs.nixlore.dev>
References: <424169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424169#issuecomment-3062063695
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I find odd to repeat the definition, Mib's definition is easy to find .

It's hard to write too much documentation. I believe having the information on how many individual bytes a unit is, is important, especially when comparing to just saying MB or megabytes. Feel free to expand on your reasoning.

When writing the docs, I could also have used the full name "mebibytes" (a more searchable and self-describing term), but preferred to use MiB so people don't erroneously shorten mebibytes to MB.
