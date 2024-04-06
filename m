From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-helm-mapkubeapis: init at 0.4.1
Date: Sat, 06 Apr 2024 03:22:49 +0000
Message-ID: <301933.c2040921078@nixpkgs.nixlore.dev>
In-Reply-To: <301933@nixpkgs.nixlore.dev>
References: <301933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301933#issuecomment-2040921078
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good to know - thank you. I've addressed your comments. I looked around at other recently `init` packages, and they seem to go with `with lib.{licenses,maintainers}`, so I chose to do that as well.
