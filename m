From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin/jellyfin-web: 10.8.13 -> 10.9.1
Date: Sun, 12 May 2024 12:08:57 +0000
Message-ID: <310932.c2106225120@nixpkgs.nixlore.dev>
In-Reply-To: <310932@nixpkgs.nixlore.dev>
References: <310932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310932#issuecomment-2106225120
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I've added the CoreText dependencies, and some others, inspired by the paperless-ngx package, which also depends on node-canvas. Note sure if every dependencies are needed, but I'll need a Darwin user to tell me that.
