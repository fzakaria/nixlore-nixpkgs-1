From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ngx is broken with uvicorn >0.25
Date: Sun, 24 Mar 2024 21:35:20 +0000
Message-ID: <298719.c2016952015@nixpkgs.nixlore.dev>
In-Reply-To: <298719@nixpkgs.nixlore.dev>
References: <298719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298719#issuecomment-2016952015
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/eliasp/nixpkgs/commit/8d7a7503fe8867b92c2d3061d546d17b29a9dc37 fixes it for me, but I feel like this quick hack isn't good enough for a PR - feel free to take it from here.
