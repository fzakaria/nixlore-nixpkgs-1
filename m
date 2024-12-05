From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] gitlab: 17.3.7 -> 17.5.2
Date: Thu, 05 Dec 2024 12:49:22 +0000
Message-ID: <360345.c2520235047@nixpkgs.nixlore.dev>
In-Reply-To: <360345@nixpkgs.nixlore.dev>
References: <360345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360345#issuecomment-2520235047
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow this broke my GitLab instance, at least gitlab-sidekiq service fails to start :(

```
Dez 05 13:32:06 picloud systemd[1]: Dependency failed for gitlab-sidekiq.service.
Dez 05 13:32:06 picloud systemd[1]: gitlab-sidekiq.service: Job gitlab-sidekiq.service/start failed with result 'dependency'.
```
