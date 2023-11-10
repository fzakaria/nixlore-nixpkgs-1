From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: `gitlab-ci-local`
Date: Fri, 10 Nov 2023 09:52:37 +0000
Message-ID: <266130.c1805420334@nixpkgs.nixlore.dev>
In-Reply-To: <266130@nixpkgs.nixlore.dev>
References: <266130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266130#issuecomment-1805420334
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another way to debug gitlab jobs is to log into the running container so that you can run commands directly in it (either via netcat or you ssh into the gitlab-runner machine and `docker exec -it <NAME>` into the container)
