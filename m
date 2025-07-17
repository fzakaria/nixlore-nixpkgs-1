From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.6.15 -> 0.6.16
Date: Thu, 17 Jul 2025 18:33:36 +0000
Message-ID: <425382.c3085046812@nixpkgs.nixlore.dev>
In-Reply-To: <425382@nixpkgs.nixlore.dev>
References: <425382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425382#issuecomment-3085046812
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol no, I assumed it builds -> it will work since the change should not be major. But it sounds like pgvector was still broken. You might want to rebase on a commit from master that includes the pgvector check bypass.
