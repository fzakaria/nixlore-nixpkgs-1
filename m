From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] k3s: use nixosTests.k3s as source reference for tests + minimal refactor
Date: Fri, 12 Jul 2024 17:53:33 +0000
Message-ID: <326575.c2226098850@nixpkgs.nixlore.dev>
In-Reply-To: <326575@nixpkgs.nixlore.dev>
References: <326575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326575#issuecomment-2226098850
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> Exception: command `crictl img | grep 'test\.local/pause'` failed (exit code 1)
> ```
> 
> Looks like this pr breaks the passthru tests.

Sadly I could not reproduce the problem.

![image](https://github.com/user-attachments/assets/7e9a4c8b-9d27-499f-a2ef-00082b538646)

~~Could be cache,~~ who knows...

Does it reproduce in your host?

Idea: I'll just rebase to master to check if re-build happens.
