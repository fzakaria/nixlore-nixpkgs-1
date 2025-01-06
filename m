From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin `stdenvNoCC` pulls in full compiler
Date: Mon, 06 Jan 2025 16:51:52 +0000
Message-ID: <371465.c2573507645@nixpkgs.nixlore.dev>
In-Reply-To: <371465@nixpkgs.nixlore.dev>
References: <371465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371465#issuecomment-2573507645
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I suppose we could omit the SDK for `stdenvNoCC`. I think this might need special handling for the fallback SDK too.
