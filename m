From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `awesome` is missing inputs
Date: Sun, 28 Jan 2024 19:01:03 +0000
Message-ID: <284596.c1913691138@nixpkgs.nixlore.dev>
In-Reply-To: <284596@nixpkgs.nixlore.dev>
References: <284596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284596#issuecomment-1913691138
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm :thinking: 

do the errors come from cmake calling `pkg-config` with `--static`? and since the static flags aren't used it causes no harm.
