From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg cockpit: error enabling admin controls when using cockpit from a different machine within the same network
Date: Sun, 23 Feb 2025 23:06:19 +0000
Message-ID: <370118.c2677169802@nixpkgs.nixlore.dev>
In-Reply-To: <370118@nixpkgs.nixlore.dev>
References: <370118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370118#issuecomment-2677169802
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a binary that is in libexec instead of bin that is badly wrapped. It's a python entrypoint that has a missing import because the builder didn't find it to automatically wrap.
