From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: borgbackup-1.2.6 on x86_64-darwin
Date: Fri, 06 Sep 2024 11:01:58 +0000
Message-ID: <267536.c2333810512@nixpkgs.nixlore.dev>
In-Reply-To: <267536@nixpkgs.nixlore.dev>
References: <267536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267536#issuecomment-2333810512
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`archiver.py::RemoteArchiverTestCase::test_sparse_file`](https://github.com/sdelements/borg/blob/c7776fa271b05746bf05f28e459e7a6eb659af68/borg/testsuite/archiver.py#L380)

trying to compile the package a few more times shows that this test case also fails, randomly (sometimes it does, sometimes it doesn't), with no changes to nix code.
