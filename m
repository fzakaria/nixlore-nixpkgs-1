From: "louis-thevenet" <louis-thevenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: 0.11.9 -> 0.13.2
Date: Wed, 09 Jul 2025 15:15:04 +0000
Message-ID: <423662.r3001975041@nixpkgs.nixlore.dev>
In-Reply-To: <423662@nixpkgs.nixlore.dev>
References: <423662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423662#pullrequestreview-3001975041
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, I get test failures when building this new version on two different computers, are you able to build the package?

```
failures:
    test_channel_diff
    test_channel_dirs
    test_channel_env
    test_channel_files
    test_channel_git_branch
    test_channel_git_log
    test_channel_git_reflog
    test_channel_text
    tv_ctrl_c
```
