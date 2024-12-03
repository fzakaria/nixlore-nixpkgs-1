From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: fix check phase for darwin 24.05 only
Date: Tue, 03 Dec 2024 13:42:27 +0000
Message-ID: <361072.c2514591834@nixpkgs.nixlore.dev>
In-Reply-To: <361072@nixpkgs.nixlore.dev>
References: <361072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361072#issuecomment-2514591834
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no it's fine to include somewhere directly I just don't know what the proper target branch is. What's the 24.05 equivalent of `master`?

Although I _am_ surprised at the low rebuild count... maybe because it fixes a previously broken package? On master, changing sbcl causes an avalanche of >1k lisp package rebuilds.
