From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: fix maintainer requests
Date: Fri, 03 Jan 2025 14:31:04 +0000
Message-ID: <370456.c2569304079@nixpkgs.nixlore.dev>
In-Reply-To: <370456@nixpkgs.nixlore.dev>
References: <370456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370456#issuecomment-2569304079
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil ~~is the following error from this PR?
It doesn't seem to fail the build, but something we should take into account most likely:~~ 

This seems to arise from users not being contributors to the repo, however I think tit might be nice to omit the output as it might confuse people analyzing the logs: https://github.com/Infinisil-s-Test-Organization/nixpkgs/actions/runs/12592351001/job/35096822060#step:6:34
```
{"message":"Not Found","documentation_url":"https://docs.github.com/rest/collaborators/collaborators#check-if-a-user-is-a-repository-collaborator","status":"404"}gh: Not Found (HTTP 404)
```
