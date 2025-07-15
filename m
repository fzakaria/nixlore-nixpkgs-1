From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_ssh_agent_auth: .so not working with PAM on aarch64-linux
Date: Tue, 15 Jul 2025 23:15:38 +0000
Message-ID: <386392.c3076026326@nixpkgs.nixlore.dev>
In-Reply-To: <386392@nixpkgs.nixlore.dev>
References: <386392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386392#issuecomment-3076026326
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nm` against an older pam_ssh_agent_auth.so, it doesn't have the undefined references for the softfp routines, so perhaps gcc's code generation has changed somehow. 25.05 switched to gcc 14 I think?
