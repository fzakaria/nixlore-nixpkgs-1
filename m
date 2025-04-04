From: "Foxboron" <Foxboron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-tpm-agent: 0.7.0 -> 0.8.0
Date: Fri, 04 Apr 2025 14:00:10 +0000
Message-ID: <394097.c2778813484@nixpkgs.nixlore.dev>
In-Reply-To: <394097@nixpkgs.nixlore.dev>
References: <394097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394097#issuecomment-2778813484
X-GitHub-Login: Foxboron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Foxboron/ssh-tpm-agent/blob/master/cmd/ssh-tpm-agent/testdata/script/agent_password.txt#L6

We create a temporary askpass binary with an assumed location `./askpass-test` which we then call through the agent. It seems to be that the relative position of this is wrong? We probably need to use an absolute path?
