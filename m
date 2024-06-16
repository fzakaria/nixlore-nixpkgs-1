From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gptscript: 0.5.0 -> 0.8.2
Date: Sun, 16 Jun 2024 23:54:25 +0000
Message-ID: <320386.c2171942621@nixpkgs.nixlore.dev>
In-Reply-To: <320386@nixpkgs.nixlore.dev>
References: <320386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320386#issuecomment-2171942621
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fine on `aarch64-darwin`, but fails at runtime - you should try adding `Security` framework to `propagatedBuildInputs`

![image](https://github.com/NixOS/nixpkgs/assets/3139724/12106432-bb59-4987-9121-2da14ec498be)
