From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] movim: include authentication patch & remove parallel dependency
Date: Sat, 27 Apr 2024 07:19:15 +0000
Message-ID: <307130.c2080397548@nixpkgs.nixlore.dev>
In-Reply-To: <307130@nixpkgs.nixlore.dev>
References: <307130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307130#issuecomment-2080397548
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If its just a small amount of files than we don't need to have parallelism, I would say. Let's make the code more robust instead.
