From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea: translation is missing for task "sync_repo_licenses"
Date: Mon, 02 Jun 2025 13:22:43 +0000
Message-ID: <413172.c2930702314@nixpkgs.nixlore.dev>
In-Reply-To: <413172@nixpkgs.nixlore.dev>
References: <413172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413172#issuecomment-2930702314
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running Gitea 1.23.8 on both stable and unstable and cannot reproduce this.

The task is unconditional upstream https://github.com/go-gitea/gitea/blob/d5bbaee64e44327e78e39ad7a1977e21ddc59e1c/services/cron/tasks_basic.go#L185

What locale do you have configured globally? Maybe it is missing in https://github.com/search?q=repo%3Ago-gitea%2Fgitea%20sync_repo_licenses&type=code ?

I think this is an upstream issue. 🤔
