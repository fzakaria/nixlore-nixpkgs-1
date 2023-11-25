From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: take header and footer on CLI
Date: Sat, 25 Nov 2023 16:05:08 +0000
Message-ID: <269905.c1826365598@nixpkgs.nixlore.dev>
In-Reply-To: <269905@nixpkgs.nixlore.dev>
References: <269905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269905#issuecomment-1826365598
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I got some type errors due to nested lookups on unimported modules, is this what you're getting as well?

that's odd, the "canonical" type check for nrd (ie, building `nixos-render-docs.tests`) doesn't get those. not sure why you're seeing that.

(the other errors we mentioned earlier will be fixed by #269918)
