From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `tests.fetchgit.fetchTags`
Date: Sun, 01 Jun 2025 15:56:29 +0000
Message-ID: <412967.c2927452118@nixpkgs.nixlore.dev>
In-Reply-To: <412967@nixpkgs.nixlore.dev>
References: <412967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412967#issuecomment-2927452118
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having got a successful build by updating the expected hash, here's the diff between the two output directories, generated with `git diff --no-index`:

```
diff --git a/nix/store/rx6lw634ik6f3q7sdk9gz7jr2a7y4vhf-fetchgit-fetch-tags-test-salted-nhxjb2vrxbj1/.git/objects/info/packs b/nix/store/143dxz6b80dsaqq0abmsp4s2yl9qjlgi-fetchgit-fetch-tags-test-salted-6xscwvaan2k9/.git/objects/info/packs
index b8ce01d75ce9..e4340e532dea 100644
--- a/nix/store/rx6lw634ik6f3q7sdk9gz7jr2a7y4vhf-fetchgit-fetch-tags-test-salted-nhxjb2vrxbj1/.git/objects/info/packs
+++ b/nix/store/143dxz6b80dsaqq0abmsp4s2yl9qjlgi-fetchgit-fetch-tags-test-salted-6xscwvaan2k9/.git/objects/info/packs
@@ -1,2 +1,2 @@
-P pack-d6e5b75fdef4dc3f214c1dcb43e37f2b0dfc5046.pack
+P pack-f45acd7ce6447c0bd369bb3546bbf8027a00b278.pack
 
diff --git a/nix/store/rx6lw634ik6f3q7sdk9gz7jr2a7y4vhf-fetchgit-fetch-tags-test-salted-nhxjb2vrxbj1/.git/objects/pack/pack-d6e5b75fdef4dc3f214c1dcb43e37f2b0dfc5046.idx b/nix/store/143dxz6b80dsaqq0abmsp4s2yl9qjlgi-fetchgit-fetch-tags-test-salted-6xscwvaan2k9/.git/objects/pack/pack-f45acd7ce6447c0bd369bb3546bbf8027a00b278.idx
similarity index 81%
rename from /nix/store/rx6lw634ik6f3q7sdk9gz7jr2a7y4vhf-fetchgit-fetch-tags-test-salted-nhxjb2vrxbj1/.git/objects/pack/pack-d6e5b75fdef4dc3f214c1dcb43e37f2b0dfc5046.idx
rename to /nix/store/143dxz6b80dsaqq0abmsp4s2yl9qjlgi-fetchgit-fetch-tags-test-salted-6xscwvaan2k9/.git/objects/pack/pack-f45acd7ce6447c0bd369bb3546bbf8027a00b278.idx
index 77fb5624a87c..d5b512236ef0 100644
Binary files a/nix/store/rx6lw634ik6f3q7sdk9gz7jr2a7y4vhf-fetchgit-fetch-tags-test-salted-nhxjb2vrxbj1/.git/objects/pack/pack-d6e5b75fdef4dc3f214c1dcb43e37f2b0dfc5046.idx and b/nix/store/143dxz6b80dsaqq0abmsp4s2yl9qjlgi-fetchgit-fetch-tags-test-salted-6xscwvaan2k9/.git/objects/pack/pack-f45acd7ce6447c0bd369bb3546bbf8027a00b278.idx differ
diff --git a/nix/store/rx6lw634ik6f3q7sdk9gz7jr2a7y4vhf-fetchgit-fetch-tags-test-salted-nhxjb2vrxbj1/.git/objects/pack/pack-d6e5b75fdef4dc3f214c1dcb43e37f2b0dfc5046.pack b/nix/store/143dxz6b80dsaqq0abmsp4s2yl9qjlgi-fetchgit-fetch-tags-test-salted-6xscwvaan2k9/.git/objects/pack/pack-f45acd7ce6447c0bd369bb3546bbf8027a00b278.pack
similarity index 99%
rename from /nix/store/rx6lw634ik6f3q7sdk9gz7jr2a7y4vhf-fetchgit-fetch-tags-test-salted-nhxjb2vrxbj1/.git/objects/pack/pack-d6e5b75fdef4dc3f214c1dcb43e37f2b0dfc5046.pack
rename to /nix/store/143dxz6b80dsaqq0abmsp4s2yl9qjlgi-fetchgit-fetch-tags-test-salted-6xscwvaan2k9/.git/objects/pack/pack-f45acd7ce6447c0bd369bb3546bbf8027a00b278.pack
index b6c779ed01a6..896ea0590902 100644
Binary files a/nix/store/rx6lw634ik6f3q7sdk9gz7jr2a7y4vhf-fetchgit-fetch-tags-test-salted-nhxjb2vrxbj1/.git/objects/pack/pack-d6e5b75fdef4dc3f214c1dcb43e37f2b0dfc5046.pack and b/nix/store/143dxz6b80dsaqq0abmsp4s2yl9qjlgi-fetchgit-fetch-tags-test-salted-6xscwvaan2k9/.git/objects/pack/pack-f45acd7ce6447c0bd369bb3546bbf8027a00b278.pack differ
diff --git a/nix/store/rx6lw634ik6f3q7sdk9gz7jr2a7y4vhf-fetchgit-fetch-tags-test-salted-nhxjb2vrxbj1/.git/objects/pack/pack-d6e5b75fdef4dc3f214c1dcb43e37f2b0dfc5046.rev b/nix/store/143dxz6b80dsaqq0abmsp4s2yl9qjlgi-fetchgit-fetch-tags-test-salted-6xscwvaan2k9/.git/objects/pack/pack-f45acd7ce6447c0bd369bb3546bbf8027a00b278.rev
similarity index 99%
rename from /nix/store/rx6lw634ik6f3q7sdk9gz7jr2a7y4vhf-fetchgit-fetch-tags-test-salted-nhxjb2vrxbj1/.git/objects/pack/pack-d6e5b75fdef4dc3f214c1dcb43e37f2b0dfc5046.rev
rename to /nix/store/143dxz6b80dsaqq0abmsp4s2yl9qjlgi-fetchgit-fetch-tags-test-salted-6xscwvaan2k9/.git/objects/pack/pack-f45acd7ce6447c0bd369bb3546bbf8027a00b278.rev
index 04db0f427815..785b0c3e235b 100644
Binary files a/nix/store/rx6lw634ik6f3q7sdk9gz7jr2a7y4vhf-fetchgit-fetch-tags-test-salted-nhxjb2vrxbj1/.git/objects/pack/pack-d6e5b75fdef4dc3f214c1dcb43e37f2b0dfc5046.rev and b/nix/store/143dxz6b80dsaqq0abmsp4s2yl9qjlgi-fetchgit-fetch-tags-test-salted-6xscwvaan2k9/.git/objects/pack/pack-f45acd7ce6447c0bd369bb3546bbf8027a00b278.rev differ
```

It's expected that the contents of the `.git` directory might change unexpectedly in the event of, say, changes to the git binary, and that would lead to the hashes of FODs changing (e.g. in eee9a856bf94bd9b5918b1f49644803621e74769 or 5a847c0878cf9cb19e49144a5d126aa35d6ef509), but I'm surprised to see inconsistent results even when the local inputs are otherwise identical. I'm particularly surprised given `tests.fetchgit.leave-git` doesn't seem to exhibit the same problem.

I know `nix-prefetch-git` [has to do some work to make the pack files deterministic](https://github.com/NixOS/nixpkgs/blob/95a780ab52c0123f91889699f3779ff1e02a5d58/pkgs/build-support/fetchgit/nix-prefetch-git#L266-L307). Possibly that's not being triggered as expected? Possibly GitHub is just not consistent about what it includes in the packfiles it sends in this scenario, and that's not being cleaned up by the function to make the `.git` directory deterministic?

The quickest solution here might be to follow the advice for the `leaveDotGit` argument and delete the `.git` directory after running the `git describe` command used in the test. That would match the behaviour I'd expect most users of the new `fetchTags` argument: use the tags for whatever they're needed for in the `postFetch` phase, then delete the `.git` directory to avoid the FOD hash being changed unnecessarily.
