From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jaxlib-bin: use correct cuda releases
Date: Sun, 04 Feb 2024 18:57:23 +0000
Message-ID: <285037.c1925881371@nixpkgs.nixlore.dev>
In-Reply-To: <285037@nixpkgs.nixlore.dev>
References: <285037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285037#issuecomment-1925881371
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@breakds,

"address comments" in nixpkgs' `git log` would lack context; when the message is too generic you can prefix it with the package name, e.g. `jaxlib-bin: do this and that`. This would suggest the scope, but not explain what the "comments" were. Can you describe what the functional change was or what underlying issue it has addressed? Also cf. https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions

(I could squash-merge with a new message now, but I think it's better if you work out the whole thing)
