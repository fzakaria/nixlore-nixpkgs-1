From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: 0.62.0 -> 0.65.0
Date: Mon, 25 Nov 2024 19:50:57 +0000
Message-ID: <358832.c2498901063@nixpkgs.nixlore.dev>
In-Reply-To: <358832@nixpkgs.nixlore.dev>
References: <358832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358832#issuecomment-2498901063
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to run `nixpkgs-review` but that required >2,000 builds on my local machine. I've got a pull request for `openai` 1.54.5 (#354068) that builds fine, that's ready to merge.

Plus it looks like 1.54 should be enough, so no need to update `openai` in this PR.
https://github.com/Aider-AI/aider/blob/2785b0a8578955d211bdd3a76ea8a0e0b8238a78/requirements.txt#L123
