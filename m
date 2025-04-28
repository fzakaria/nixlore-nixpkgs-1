From: "morten-b" <morten-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `azure-functions-core-tools` templates are missing from `24.05` package
Date: Mon, 28 Apr 2025 08:45:05 +0000
Message-ID: <317497.c2834474499@nixpkgs.nixlore.dev>
In-Reply-To: <317497@nixpkgs.nixlore.dev>
References: <317497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317497#issuecomment-2834474499
X-GitHub-Login: morten-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Coming from a different problem but the cause is the same, this also affects `in-proc8` and `in-proc6` folders not present.

I noticed this as well - I've had to build my own package, since I'm developing towards in-proc8.

@mdarocha is there any chance we could revert on the build strategy? 

I understand that its preferable to build from source when possible, but there are some large downsides here, with missing template and binaries.
