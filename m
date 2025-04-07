From: "phozzy" <phozzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opentelemetry-collector: validate config
Date: Mon, 07 Apr 2025 17:02:00 +0000
Message-ID: <392701.c2784017719@nixpkgs.nixlore.dev>
In-Reply-To: <392701@nixpkgs.nixlore.dev>
References: <392701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392701#issuecomment-2784017719
X-GitHub-Login: phozzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bouk previously `ExecStart = "${getExe opentelemetry-collector} --config=file:${conf}";` this conf was set using let. Where do you do it now? Probably I'm blind and just don't see it 😄 
P.S. Found it. Looks good
