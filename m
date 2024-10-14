From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcc: wrong PYTHONPATH
Date: Mon, 14 Oct 2024 02:15:25 +0000
Message-ID: <348354.c2409750985@nixpkgs.nixlore.dev>
In-Reply-To: <348354@nixpkgs.nixlore.dev>
References: <348354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348354#issuecomment-2409750985
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `nix-shell -p "python3.withPackages (ps: [ ps.bcc ])"`.
