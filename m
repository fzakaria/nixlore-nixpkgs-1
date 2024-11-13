From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redmine: 5.1.7 -> 6.0.4
Date: Wed, 13 Nov 2024 23:36:37 +0000
Message-ID: <355760.c2475040801@nixpkgs.nixlore.dev>
In-Reply-To: <355760@nixpkgs.nixlore.dev>
References: <355760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355760#issuecomment-2475040801
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone has an idea why two versions of stringio are installed?
```
machine # [   12.894539] redmine-pre-start[1069]: WARN: Unresolved or ambiguous specs during Gem::Specification.reset:
machine # [   12.895271] redmine-pre-start[1069]:       stringio (>= 0)
machine # [   12.903909] redmine-pre-start[1069]:       Available/installed versions of this gem:
machine # [   12.904823] redmine-pre-start[1069]:       - 3.1.2
machine # [   12.905463] redmine-pre-start[1069]:       - 3.1.1
machine # [   12.906039] redmine-pre-start[1069]: WARN: Clearing out unresolved specs. Try 'gem cleanup <gem>'
machine # [   12.906801] redmine-pre-start[1069]: Please report a bug if this causes problems.
```
