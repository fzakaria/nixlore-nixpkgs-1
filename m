From: "hacklschorsch" <hacklschorsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] gitlab-runner: 16.11.1 -> 17.1.0
Date: Thu, 11 Jul 2024 12:15:55 +0000
Message-ID: <321783.c2222779731@nixpkgs.nixlore.dev>
In-Reply-To: <321783@nixpkgs.nixlore.dev>
References: <321783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321783#issuecomment-2222779731
X-GitHub-Login: hacklschorsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hem.

My #324042 and #324066 have landed in `master`, but I don't love changing our 'stable' nixpkgs all the time.

Simplest workaround I found to fix our setup was changing to this:

```nix
registrationFlags = [ "--pre-get-sources-script=${preCloneScript}" ];
```
