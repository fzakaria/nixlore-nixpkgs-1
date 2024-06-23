From: "liam-murphy14" <liam-murphy14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add python undetected chromedriver
Date: Sun, 23 Jun 2024 20:15:36 +0000
Message-ID: <316536.c2185312096@nixpkgs.nixlore.dev>
In-Reply-To: <316536@nixpkgs.nixlore.dev>
References: <316536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316536#issuecomment-2185312096
X-GitHub-Login: liam-murphy14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @ToasterUwU, I just tried it on my Linux laptop and getting the same error :( I will take a look either later today or tomorrow and try to fix it. 

It appears that on Linux, uc is not recognizing the pre patched binary as patched, and is trying to patch it again. That is why we are seeing the permissions issue, since it's read only after build time. I will do some debugging and see if the patch call during build time is failing or something like that. 

Thanks for taking a look !
