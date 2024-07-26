From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove trailing space in description
Date: Fri, 26 Jul 2024 01:35:15 +0000
Message-ID: <330042.c2251790026@nixpkgs.nixlore.dev>
In-Reply-To: <330042@nixpkgs.nixlore.dev>
References: <330042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330042#issuecomment-2251790026
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you post the code that you used to generate this, and amend your commit description to include the code?
> 
> Hum I used `grep -rP 'description\s+=\s+"[^"]+[ ]";' | cut -d ':' -f 1 | xargs -i nvim {}` which opens a `nvim` instance for each match of the previous regex, then sorted them by hand, avoiding generated packages list
> 
> Should I amend with that command?

Definitely. I was under the impression that this was a fully automatic change, but I was mistaken :sweat_smile:
