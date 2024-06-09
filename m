From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Sun, 09 Jun 2024 15:39:05 +0000
Message-ID: <315409.c2156659047@nixpkgs.nixlore.dev>
In-Reply-To: <315409@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#issuecomment-2156659047
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can now run it and and do some stuff with it, thanks! While testing it with [score-examples](https://github.com/ossia/score-examples), I found some bugs, (visual glitches, some texture wouldn't be created), but I'm not sure whether it comes from the packaging.

---

Result of `nixpkgs-review pr 315409` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ossia-score
