From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Thu, 28 Aug 2025 16:16:57 +0000
Message-ID: <423945.r3165558715@nixpkgs.nixlore.dev>
In-Reply-To: <423945@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#pullrequestreview-3165558715
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Another suggestion: setting [`REGINA_PYLIBDIR`](https://github.com/regina-normal/regina/blob/regina-7.3.1/python/regina-python.in#L184) in a wrapper is probably a more robust way of getting Regina to find its Python module, and depends less on how `regina-python.in` looks than patching that manually.
