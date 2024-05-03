From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pgbouncer: add services.pgbouncer.settings option
Date: Fri, 03 May 2024 04:13:56 +0000
Message-ID: <308700.c2092091081@nixpkgs.nixlore.dev>
In-Reply-To: <308700@nixpkgs.nixlore.dev>
References: <308700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308700#issuecomment-2092091081
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

W.r.t. `notify-reload` vs `notify`:

Systemd docs: https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#:~:text=Behavior%20of%20notify-reload,reloading%20of%20the%20service's%20configuration%2E.

Relevant pgbouncer code: https://github.com/pgbouncer/pgbouncer/blob/6c629ab98e8c06aec05feda49019908693121755/src/main.c#L546-L554
