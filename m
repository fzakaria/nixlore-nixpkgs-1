From: "yfyf" <yfyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `vmTools.runInLinuxVM` fails upon `__structuredAttrs = true`, complaining `mkdir: missing operand`
Date: Mon, 07 Oct 2024 09:51:50 +0000
Message-ID: <334705.c2396451455@nixpkgs.nixlore.dev>
In-Reply-To: <334705@nixpkgs.nixlore.dev>
References: <334705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334705#issuecomment-2396451455
X-GitHub-Login: yfyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there maybe possible workarounds for this issue? I was hoping to use `unsafeDiscardReferences` to speed up building disk images using `runInLinuxVM`, but this prevents it unfortunately.
