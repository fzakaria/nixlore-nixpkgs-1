From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: Increase default heap size to 3GB.
Date: Fri, 22 Mar 2024 19:22:30 +0000
Message-ID: <298034.r1955630085@nixpkgs.nixlore.dev>
In-Reply-To: <298034@nixpkgs.nixlore.dev>
References: <298034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298034#pullrequestreview-1955630085
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am not a fan of changing the default [edit: in nixpkgs]. This should be taken up with SBCL devs, it's not for us to decide. They say 1GiB, we do 1GiB.

I do like the idea of allowing this to be more easily configured, but it should probably be a setuphook and a wrapper to do so, just as how nix controls e.g. GCC.
