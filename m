From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vllm: use python 3.12 temporarily
Date: Sat, 21 Jun 2025 12:14:47 +0000
Message-ID: <418533.c2993550765@nixpkgs.nixlore.dev>
In-Reply-To: <418533@nixpkgs.nixlore.dev>
References: <418533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418533#issuecomment-2993550765
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add `disabled = pythonAtLeast "3.13";` if the module also doesn't work with 3.13.
