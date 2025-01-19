From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: skip some failing tests on darwin
Date: Sun, 19 Jan 2025 01:15:20 +0000
Message-ID: <374697.c2600377119@nixpkgs.nixlore.dev>
In-Reply-To: <374697@nixpkgs.nixlore.dev>
References: <374697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374697#issuecomment-2600377119
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps these flags are no longer needed?

I got the following error when checkFlags was empty.
```
ruff-aarch64-darwin> failures:
ruff-aarch64-darwin>     add_search_path
ruff-aarch64-darwin>     changed_file
ruff-aarch64-darwin>     changed_versions_file
ruff-aarch64-darwin>     deleted_file
ruff-aarch64-darwin>     directory_deleted
ruff-aarch64-darwin>     directory_moved_to_project
ruff-aarch64-darwin>     directory_moved_to_trash
ruff-aarch64-darwin>     directory_renamed
ruff-aarch64-darwin>     hard_links_in_project
ruff-aarch64-darwin>     hard_links_to_target_outside_project
ruff-aarch64-darwin>     move_file_to_project
ruff-aarch64-darwin>     move_file_to_trash
ruff-aarch64-darwin>     nested_projects_delete_root
ruff-aarch64-darwin>     new_file
ruff-aarch64-darwin>     new_ignored_file
ruff-aarch64-darwin>     rename_file
ruff-aarch64-darwin>     search_path
ruff-aarch64-darwin>     unix::changed_metadata
ruff-aarch64-darwin>     unix::symlink_inside_project
ruff-aarch64-darwin>     unix::symlinked_module_search_path
ruff-aarch64-darwin> 
ruff-aarch64-darwin> test result: FAILED. 1 passed; 20 failed; 1 ignored; 0 measured; 0 filtered out; finished in 31.27s
```
