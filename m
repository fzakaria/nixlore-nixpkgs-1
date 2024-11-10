From: "mastoca" <mastoca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Sun, 10 Nov 2024 18:00:31 +0000
Message-ID: <354969.c2466828282@nixpkgs.nixlore.dev>
In-Reply-To: <354969@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#issuecomment-2466828282
X-GitHub-Login: mastoca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to link in cuda when I tried building it with the changes above... I'm still doing some more tests. I also noticed in $out/bin/ there's also now a **runner** binary which I don't think I had seen before.

I tried wrapProgram on runner as well but still no cuda. 

so far all inference is landing on only cpu.
