From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module improvement: gitlab-runner settings for individual runners
Date: Mon, 29 Jun 2026 09:39:03 +0000
Message-ID: <326256.c4831030735@nixpkgs.nixlore.dev>
In-Reply-To: <326256@nixpkgs.nixlore.dev>
References: <326256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326256#issuecomment-4831030735
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned by @gabyx, most settings have environment variables that can be placed in `authenticationTokenConfigFile`, `registrationConfigFile` or `environmentVariables`. There's a list in the `gitlab-runner register --help` menu. Taking the examples from this thread:

- `--output-limit`: `$RUNNER_OUTPUT_LIMIT`
- `--docker-network-mode`: `$DOCKER_NETWORK_MODE`
