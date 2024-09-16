From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Mon, 16 Sep 2024 13:56:16 +0000
Message-ID: <339197.c2352999903@nixpkgs.nixlore.dev>
In-Reply-To: <339197@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#issuecomment-2352999903
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realize that something is still wrong with the "fixed" shebang. While execution works fine when running on the host, using `docker.enabled = true` yields issues (`bash` not found). I'll have to investigate this :(
