From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_solana-cli_1.14.23=E2=86=92_1.16.27?=
Date: Sat, 13 Jan 2024 17:52:26 +0000
Message-ID: <280604.c1890621183@nixpkgs.nixlore.dev>
In-Reply-To: <280604@nixpkgs.nixlore.dev>
References: <280604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280604#issuecomment-1890621183
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > So until is fixed I can't do anything more, as soon as it is fixed I will post my pr
> 
> Thanks @aikooo7 , did you manage to build it for the current version? (`1.14.23`) On the master of nixpkgs I couldn't even build the existing version of Solana due a rocksdb issue
> 
> ```
> "enum_(unnamed_at_rocksdb/include/rocksdb/c_h_981_1)" is not a valid Ident
> ```

Hello @arijoon I didn't test it and I don't think I need since I made it able to compile 1.16.27

> I also found this commit on homebrew PRs. Seems like they patched this part in order to make the build work: https://github.com/Homebrew/homebrew-core/pull/156930/files

I appreciate the citation, with the patch used by them I was able to fix it, appreciate your help
