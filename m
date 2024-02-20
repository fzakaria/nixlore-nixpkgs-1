From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: workDir doesn't work
Date: Tue, 20 Feb 2024 14:50:29 +0000
Message-ID: <289422.c1954378646@nixpkgs.nixlore.dev>
In-Reply-To: <289422@nixpkgs.nixlore.dev>
References: <289422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289422#issuecomment-1954378646
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting this! I don't agree that "`workDir` is basically completely broken and unusable"; it works fine in our runner configurations. However, I understand that you may have a different idea of what the `workDir` option should be able to do for you. Please also note that the ["service will clean this directory on each service start"](https://search.nixos.org/options?channel=unstable&show=services.github-runners.%3Cname%3E.workDir&from=0&size=100&sort=relevance&type=packages&query=services.github-runners.%3Cname%3E.workDir).

Could you please describe in more detail what you are trying to do and I'll try to help? I'm also happy to review a PR if you come up with a solution to your problem. We're always looking to improve the module 🙂
