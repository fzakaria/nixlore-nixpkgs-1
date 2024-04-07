From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 261 -> 263
Date: Sun, 07 Apr 2024 17:48:29 +0000
Message-ID: <300021.c2041543255@nixpkgs.nixlore.dev>
In-Reply-To: <300021@nixpkgs.nixlore.dev>
References: <300021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300021#issuecomment-2041543255
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for root-causing the issue, @amarshall. The PR title needs an update to 263 but otherwise looks good with #302348 applied.

Result of `nixpkgs-review pr 300021` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
