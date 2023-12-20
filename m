From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail: ensure latest plugins are used
Date: Wed, 20 Dec 2023 20:14:06 +0000
Message-ID: <275520.c1865073087@nixpkgs.nixlore.dev>
In-Reply-To: <275520@nixpkgs.nixlore.dev>
References: <275520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275520#issuecomment-1865073087
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO modifying the users' configuration is a quite ugly hack to fix this. I would prefer to patch claws-mail itself to be able to load modules relative to its install directory. What do you think?

Yes, this would definitely be the more pure approach and I have mixed feelings regarding this proposed change. However, such a Claws Mail patch would be bigger than this small awk script. I will try looking into "how much bigger" this would actually be and then decide if I'm going to try it. Please feel free to ping me if nothing has happened for over a month.
