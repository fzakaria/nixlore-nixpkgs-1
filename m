From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: 1.7.7 -> 1.8.0
Date: Fri, 31 May 2024 20:20:33 +0000
Message-ID: <315808.c2142926659@nixpkgs.nixlore.dev>
In-Reply-To: <315808@nixpkgs.nixlore.dev>
References: <315808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315808#issuecomment-2142926659
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben this PR updated the `nomad_1_7` attribute to nomad 1.8.0, while previously each minor version received it's own attribute, in this case it should've been `nomad_1_8`.I don't think this necessarily has to be reverted, but should at least be fixed forward.
