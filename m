From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: patch bugs involving EM_CACHE permissions
Date: Thu, 29 May 2025 15:57:30 +0000
Message-ID: <411251.c2919855333@nixpkgs.nixlore.dev>
In-Reply-To: <411251@nixpkgs.nixlore.dev>
References: <411251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411251#issuecomment-2919855333
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. To confirm, this doesn't obviate the need for EM_CACHE, right? It only makes it work under 4.0.x again as was the case with 3.x?
