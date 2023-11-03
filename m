From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitmproxy: 9.0.1 -> 10.1.1
Date: Fri, 03 Nov 2023 12:29:06 +0000
Message-ID: <264207.c1792352599@nixpkgs.nixlore.dev>
In-Reply-To: <264207@nixpkgs.nixlore.dev>
References: <264207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264207#issuecomment-1792352599
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure this is nixpkgs-review messing with the PYTHONPATH. I wonder if we should just make `buildPythonApplication` drop outside PYTHONPATH unconditionally...
