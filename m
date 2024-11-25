From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.18.2 -> 0.20.2
Date: Mon, 25 Nov 2024 21:57:08 +0000
Message-ID: <358093.c2499118807@nixpkgs.nixlore.dev>
In-Reply-To: <358093@nixpkgs.nixlore.dev>
References: <358093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358093#issuecomment-2499118807
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nim65s same error: https://github.com/NixOS/nixpkgs/pull/358093/checks?check_run_id=33483089572

I would guess you must've got sha256-APo3AjKM3n/lS5QZg0VEW83RAZIm6T5/itADPQ4qSNs= cached in the local store (can be verified by `--rebuild`ing the fod)?
