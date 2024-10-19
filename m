From: "thomaseizinger" <thomaseizinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reference to `elixir` is not substitued in `elixir-ls` launch script
Date: Sat, 19 Oct 2024 22:22:03 +0000
Message-ID: <349446.c2424246262@nixpkgs.nixlore.dev>
In-Reply-To: <349446@nixpkgs.nixlore.dev>
References: <349446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349446#issuecomment-2424246262
X-GitHub-Login: thomaseizinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess what we could do is match on the entire line including `echo "" | `?
