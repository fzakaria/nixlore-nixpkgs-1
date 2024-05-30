From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llef: unstable-2023-10-18 -> 1.1.0
Date: Thu, 30 May 2024 10:47:17 +0000
Message-ID: <303800.c2139283201@nixpkgs.nixlore.dev>
In-Reply-To: <303800@nixpkgs.nixlore.dev>
References: <303800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303800#issuecomment-2139283201
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nrabulinski if you change commit message to `llvmPackages.lldbPlugins.llef: unstable-2023-10-18 -> 1.0.0-unstable-2024-05-01` ofborg will do the build automatically 

also to invoke ofborg you need to use mention eg
@ofborg build llvmPackages_18.lldbPlugins.llef
