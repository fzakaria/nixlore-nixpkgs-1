From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mesonEmulatorHook:_don=E2=80=99t_use_`lib.escap?= =?utf-8?q?eShellArg`?=
Date: Mon, 09 Sep 2024 14:05:34 +0000
Message-ID: <336890.c2338222972@nixpkgs.nixlore.dev>
In-Reply-To: <336890@nixpkgs.nixlore.dev>
References: <336890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336890#issuecomment-2338222972
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wish the format was
> 
> ```
> Merge #123: PR title
> 
> …PR cover letter…
> ```
> 
> rather than
> 
> ```
> Merge pull request #123 from somebody/useless-branch-name
> 
> PR title
> ```

There is a GitHub setting for better merge commit messages, its "Pull request title and description", though it doesn't quite match exactly what you'd prefer it is a huge improvement over the default. Messages end up looking like:

```
PR title (#PRNUM)

PR description
```

![image](https://github.com/user-attachments/assets/4b42af8a-7b25-4149-93ee-f298d1cb3484)
