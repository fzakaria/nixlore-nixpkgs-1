From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-tpm-agent: 0.3.1 -> 0.6.0
Date: Fri, 23 Aug 2024 12:36:55 +0000
Message-ID: <327326.c2307004954@nixpkgs.nixlore.dev>
In-Reply-To: <327326@nixpkgs.nixlore.dev>
References: <327326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327326#issuecomment-2307004954
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that 0.5.0 introduces breaking changes to the key format, users with existing keys from earlier versions must regenerate their keys (or use an older version). More info at: 

https://github.com/Foxboron/ssh-tpm-agent/releases/tag/v0.5.0
