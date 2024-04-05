From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vsliveshare.vsliveshare: 1.0.5900 -> 1.0.5918
Date: Fri, 05 Apr 2024 21:14:15 +0000
Message-ID: <301921.c2040633792@nixpkgs.nixlore.dev>
In-Reply-To: <301921@nixpkgs.nixlore.dev>
References: <301921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301921#issuecomment-2040633792
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should be a discrete change as in it's own PR because it is a meta change of how _all_ vscode extensions work.

I'll move this to a fresh PR in a moment. Although I disagree about it *affecting* other VS Code extensions, since it should be back-compatible, and is only widening the set of accepted attributes.

> I'm pretty sure that the hash change is welcomed.

Thanks, and I think this is likely as well. :)
