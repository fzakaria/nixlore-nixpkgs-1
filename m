From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: increase uwsgi buffer size
Date: Thu, 05 Dec 2024 20:59:47 +0000
Message-ID: <359037.c2521400753@nixpkgs.nixlore.dev>
In-Reply-To: <359037@nixpkgs.nixlore.dev>
References: <359037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359037#issuecomment-2521400753
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly I have no idea how to find a sane value for this. If you say we should just set it to 8k at first and see if that solves the problems, I'm happy to change it that.
