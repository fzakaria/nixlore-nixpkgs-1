From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.9.1 -> 0.9.2
Date: Sat, 18 Jan 2025 02:00:15 +0000
Message-ID: <374335.c2599468337@nixpkgs.nixlore.dev>
In-Reply-To: <374335@nixpkgs.nixlore.dev>
References: <374335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374335#issuecomment-2599468337
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests fail on darwin.
I think these tests should be skipped since checkFlags contains something that disables similar tests.

```
failures:
    change_python_version_and_platform
    directory_moved_to_project
    hard_links_in_project
    hard_links_to_target_outside_project
    move_file_to_project
    nested_projects_delete_root
    unix::symlink_inside_project
```
