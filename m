From: "Agnishom" <Agnishom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcbuild.xcrun: issues in fallback handling
Date: Fri, 31 Oct 2025 02:11:26 +0000
Message-ID: <376958.c3471021813@nixpkgs.nixlore.dev>
In-Reply-To: <376958@nixpkgs.nixlore.dev>
References: <376958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376958#issuecomment-3471021813
X-GitHub-Login: Agnishom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way to fix this is to add `unset DEVELOPER_DIR` to your shell hook.
I have no idea what this does. If anyone knows better, please comment!
