From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support `import bcc`
Date: Mon, 12 Feb 2024 13:22:22 +0000
Message-ID: <288238.c1938671683@nixpkgs.nixlore.dev>
In-Reply-To: <288238@nixpkgs.nixlore.dev>
References: <288238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288238#issuecomment-1938671683
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bcc doesn't depend on kernel anymore, so the second half of the comment you linked at isn't required and we can just move the package & add a compat alias.

Technically you should already be able to use bcc as `import bcc` by magic'ing the correct site path, but I agree it's better to move it - patch welcome!
