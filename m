From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: 1.1.0 -> 1.1.2
Date: Wed, 02 Oct 2024 07:35:15 +0000
Message-ID: <344532.c2387813680@nixpkgs.nixlore.dev>
In-Reply-To: <344532@nixpkgs.nixlore.dev>
References: <344532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344532#issuecomment-2387813680
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to report that building lowdown from this PR branch succeeded 🎉
Thanks for the fix, @trofi, well done!

Unfortunately I had to abort the `nixpkgs-review` as it was taking too many resources on my system. Before aborting I did see a build failure with `zig-0.11.0`:
`error: unable to find Dynamic system library 'z' using strategy 'paths_first'.`

See [zig-0.11.0-error.log](https://github.com/user-attachments/files/17221297/zig-0.11.0-error.log) for details, hope this helps:
