From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Fri, 26 Jan 2024 15:07:41 +0000
Message-ID: <282912.c1912219361@nixpkgs.nixlore.dev>
In-Reply-To: <282912@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#issuecomment-1912219361
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that helps a lot to know -- my local checkout was building `.#python3.pkgs.pytest-django` fine... so I don't see why my checkout would be fine for that but fail on `pytest-django` when building `healthchecks`.

Let me pull and rebase and take another look.
