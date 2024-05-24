From: "billyb2" <billyb2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flyctl: 0.2.52 -> 0.2.55
Date: Fri, 24 May 2024 21:25:35 +0000
Message-ID: <313157.c2130383860@nixpkgs.nixlore.dev>
In-Reply-To: <313157@nixpkgs.nixlore.dev>
References: <313157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313157#issuecomment-2130383860
X-GitHub-Login: billyb2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, i'm upstream :). why would `TestToTestMachineConfig` require network access? We're reading from a toml file and making sure it's producing a specific output.
