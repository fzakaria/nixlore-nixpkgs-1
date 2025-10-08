From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Wed, 08 Oct 2025 09:32:56 +0000
Message-ID: <380731.c3380662293@nixpkgs.nixlore.dev>
In-Reply-To: <380731@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#issuecomment-3380662293
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been using this PR for a couple of days, and it works almost well.
I have one issue: the agent doesn't report the Docker-related stuff because it doesn't have the right to do so.
```log
DEBUG Containers err="Get \"http://localhost/containers/json\": dial unix /var/run/docker.sock: connect: permission denied"
```
I bypassed this by setting it to root, but this is obviously not a good method.
