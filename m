From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Marvin v3: Tracking a PR's lifecycle
Date: Thu, 26 Jun 2025 21:49:18 +0000
Message-ID: <371069.c3010248931@nixpkgs.nixlore.dev>
In-Reply-To: <371069@nixpkgs.nixlore.dev>
References: <371069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371069#issuecomment-3010248931
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`status:success` matches prs with all green CI already, but being able to check if at least one of the linuxes and one of the darwin builds have completed would be great. (i haven't used `status:success` for months due to the slow `x86_64-darwin` builder)

> Would it make sense to put those into 9.needs instead? They really indicate a lack of certain resources on the PR.

:+1:
