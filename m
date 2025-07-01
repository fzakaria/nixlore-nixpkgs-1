From: "Fizzadar" <Fizzadar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyinfra: test_put_file_sudo fails
Date: Tue, 01 Jul 2025 10:05:22 +0000
Message-ID: <418447.c3023137428@nixpkgs.nixlore.dev>
In-Reply-To: <418447@nixpkgs.nixlore.dev>
References: <418447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418447#issuecomment-3023137428
X-GitHub-Login: Fizzadar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is caused by a flake in the tests I've been seeing on CI runs a lot recently: https://github.com/pyinfra-dev/pyinfra/actions/runs/15982072174/job/45078527499. WIP fix here: https://github.com/pyinfra-dev/pyinfra/pull/1386, will land in next release.
