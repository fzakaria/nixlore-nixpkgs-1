From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: don't export `multiPaths` attribute
Date: Tue, 23 Jan 2024 22:20:20 +0000
Message-ID: <277494.c1907017880@nixpkgs.nixlore.dev>
In-Reply-To: <277494@nixpkgs.nixlore.dev>
References: <277494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277494#issuecomment-1907017880
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm much less confident in this change than in the previous one, though maybe I'm missing context. I don't know what user code might be using `multiPaths`.
