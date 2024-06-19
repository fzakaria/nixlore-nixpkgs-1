From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `torch.compile` fails because it does not find `ldconfig -p`
Date: Wed, 19 Jun 2024 16:14:06 +0000
Message-ID: <320854.c2179062960@nixpkgs.nixlore.dev>
In-Reply-To: <320854@nixpkgs.nixlore.dev>
References: <320854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320854#issuecomment-2179062960
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case this is the same error propagating from triton, could you please test https://github.com/NixOS/nixpkgs/pull/320888? I probably won't get around to do this myself for another week
