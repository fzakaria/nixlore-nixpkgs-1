From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: use upstream launcher script
Date: Wed, 27 Nov 2024 22:14:04 +0000
Message-ID: <359451.c2504885191@nixpkgs.nixlore.dev>
In-Reply-To: <359451@nixpkgs.nixlore.dev>
References: <359451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359451#issuecomment-2504885191
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've modified the patch to use `echo` and vanilla Bash variable substitution instead of a complicated `sed` invocation; hopefully it's easier to read now.
