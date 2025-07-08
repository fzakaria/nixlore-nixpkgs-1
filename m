From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `security.acme` requires too strict assertions.
Date: Tue, 08 Jul 2025 15:46:18 +0000
Message-ID: <370825.c3049462045@nixpkgs.nixlore.dev>
In-Reply-To: <370825@nixpkgs.nixlore.dev>
References: <370825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370825#issuecomment-3049462045
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One hitch that I've run into is that the existing environmentFile options are per-provider, and the email is a value for the whole binary, so there's currently no way to pass an environment variable to the module.
