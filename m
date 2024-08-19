From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-web: don't inherit jitsi-meet's knownVulnerabilities
Date: Mon, 19 Aug 2024 13:57:58 +0000
Message-ID: <335753.c2296648407@nixpkgs.nixlore.dev>
In-Reply-To: <335753@nixpkgs.nixlore.dev>
References: <335753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335753#issuecomment-2296648407
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it depends on the jitsi server.
But right now, vodozemac is mentionned in https://jitsi.org/blog/a-stepping-stone-towards-end-to-end-encryption-on-mobile/ but nothing yet is in https://github.com/search?q=org%3Ajitsi+vodozemac&type=code. So: yes, libolm will be used.
