From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Wed, 18 Jun 2025 14:48:55 +0000
Message-ID: <417630.c2984526414@nixpkgs.nixlore.dev>
In-Reply-To: <417630@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#issuecomment-2984526414
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I submitted a PR to upstream so that `versionCheckHook` will work and to make building from source  possible (e.g. dependency resolution doesn't work yet with a mitmcache) https://github.com/structurizr/cli/pull/175
