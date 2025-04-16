From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: 0.38.3 -> 0.39
Date: Wed, 16 Apr 2025 21:51:45 +0000
Message-ID: <398524.c2810895523@nixpkgs.nixlore.dev>
In-Reply-To: <398524@nixpkgs.nixlore.dev>
References: <398524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398524#issuecomment-2810895523
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails for me on `x86_64-linux`
build log of `nix build github:damiencassou/nixpkgs/notmuch-0.39#notmuch`
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/22fdld3xal9lxm4kp66464b6f82qxp7j-notmuch-0.39.tar.xz
source root is notmuch-0.39
setting SOURCE_DATE_EPOCH to timestamp 1742076275 of file "notmuch-0.39/vim/syntax/notmuch-show.vim"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in configure test/
configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/sh"
test/valgrind/valgrind.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T550-db-features.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T210-raw.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T380-atomicity.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T566-lib-message.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T220-reply.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T110-search-position-overlap-bug.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T120-search-insufficient-from-quoting.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T500-search-date.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T470-missing-headers.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T720-lib-lifetime.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T090-search-output.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T770-emacs-subject-warnings.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T081-sexpr-search.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T391-python-cffi.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T565-lib-tags.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T050-new.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T520-show.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T690-command-line-args.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T300-encoding.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T350-crypto.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T206-author-separator.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T140-excludes.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T440-emacs-hello.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T710-message-id.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T600-named-queries.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T230-reply-to-sender.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T595-reopen.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T570-revision-tracking.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T020-compact.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T453-emacs-reply.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T660-bad-date.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T750-gzip.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T670-duplicate-mid.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T730-emacs-forwarding.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T200-thread-naming.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T160-json.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T760-as-text.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/json_check_nodes.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/bin/python3"
test/T358-emacs-protected-headers.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T592-thread-breakage.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T461-emacs-search-exclude.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T405-external.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T170-sexp.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T510-thread-replies.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T240-dump-restore.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T270-author-order.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T392-python-cffi-notmuch.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T455-emacs-charsets.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T530-upgrade.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T400-hooks.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T360-symbol-hiding.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T750-user-header.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T290-long-id.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T430-emacs-address-cleaning.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T564-lib-query.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T560-lib-error.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T095-address.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T355-smime.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T420-emacs-test-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T410-argument-parsing.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T454-emacs-dont-reply-names.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T051-new-renames.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T150-tagging.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T850-git.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T260-thread-order.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T640-database-modified.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T080-search.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T680-html-indexing.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T030-config.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T340-maildir-sync.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T650-regexp-query.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T310-emacs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T180-text.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T562-lib-database.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T357-index-decryption.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T720-emacs-attachment-warnings.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T130-search-limiting.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T370-search-folder-coherence.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T010-help-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T700-reindex.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T580-thread-search.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T035-read-config.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/notmuch-test: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T450-emacs-show.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T810-tsan.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T190-multipart.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T585-thread-subquery.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T351-pgpmime-mangling.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T356-protected-headers.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T100-search-by-folder.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T205-author-naming.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T610-message-property.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T480-hex-escaping.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T330-emacs-subject-to-filename.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T460-emacs-tree.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T800-asan.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T490-parse-time-string.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T563-lib-directory.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T630-emacs-draft.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T385-transactions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T000-basic.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T568-lib-thread.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T620-lock.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T395-ruby.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T131-show-limiting.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T465-emacs-unthreaded.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T280-from-guessing.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/aggregate-results.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T070-insert.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T740-body.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T312-emacs-hl-line.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T060-count.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T250-uuencode.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T590-libconfig.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T320-emacs-large-search-buffer.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T315-emacs-tagging.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/test-verbose: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T040-setup.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
test/T055-path-config.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash"
substituteStream() in derivation notmuch-0.39: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'lib/Makefile.local')
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
configure flags: --disable-dependency-tracking --prefix=/nix/store/f0xyp0casjb7mfvkdij1chy9n9n6g68l-notmuch-0.39 --zshcompletiondir=/nix/store/f0xyp0casjb7mfvkdij1chy9n9n6g68l-notmuch-0.39/share/zsh/site-functions --bashcompletiondir=/nix/store/f0xyp0casjb7mfvkdij1chy9n9n6g68l-notmuch-0.39/share/bash-completion/completions --infodir=/nix/store/9p03l1f93d7g9dglypj4i8d44iqv90r3-notmuch-0.39-info/share/info --emacslispdir=/nix/store/zfx49cjp37vq8dgbqhvc3fc2xq9dc9sa-notmuch-0.39-emacs/share/emacs/site-lisp
Welcome to Notmuch, a system for indexing, searching and tagging your email.

We hope that the process of building and installing notmuch is quick
and smooth so that you can soon be reading and processing your email
more efficiently than ever.

If anything goes wrong in the configure process, you can override any
decisions it makes by manually editing the Makefile.config file that
it creates. Also please do as much as you can to figure out what could
be different on your machine compared to those of the notmuch
developers. Then, please email those details to the Notmuch list
(notmuch@notmuchmail.org) so that we can hopefully make future
versions of notmuch easier for you to use.

We'll now investigate your system to verify that all required
dependencies are available:

Sanity checking C compilation environment... OK.
Sanity checking C++ compilation environment... OK.
C compiler supports address sanitizer... Yes.
C compiler supports thread sanitizer... Yes.
Reading libnotmuch version from source... OK.
Checking for Xapian development files (>= 1.4.0)... Yes (1.4.27).
Checking for GMime development files (>= 3.0.3)... Yes.
Checking for GMime session key extraction support... OK.
Checking for GMime X.509 certificate validity... Yes.
Checking whether GMime emits email addresses with angle brackets... No.
Checking signature verification when decrypting using session keys... Yes.
Checking for Glib development files (>= 2.22)... Yes.
Checking for zlib (>= 1.2.5.2)... Yes.
Checking for talloc development files... Yes.
Checking for bash... Yes (/nix/store/m3hnxdlz6v6650ggqz29nsqbvzvdvnsy-bash-interactive-5.2p37/bin/bash).
Checking for perl... Yes (/nix/store/nkn5ylz22hb1069w8q7n76dacm6jkw4k-perl-5.40.0/bin/perl).
Checking for python... Yes (python3).
Checking for python3 (>= 3.5)...Yes.
Checking for python3 version ...(3.12)
Checking for python 3.12 development files...Yes.
Checking for python3 cffi and setuptools... No (will not install CFFI-based python bindings).
Checking for python3 pytest (>= 3.0)... No (will not test CFFI-based python bindings).
Checking for valgrind development files... No (but that's fine).
Checking for bash-completion (>= 1.90)... No (will not install bash completion).
Checking for sfsexp... Yes.
Checking if emacs (>= 25) is available... Yes.
Checking if doxygen is available... Yes.
Checking for ruby development files... Yes.
Checking if sphinx is available and supports nroff output... Yes.
Checking if makeinfo is available... Yes.
Checking if install-info is available... Yes.
Checking if desktop-file-install is available... No (so will not install .desktop file).
Checking for cppcheck... No.
Checking which platform we are on... Linux
Checking for /nix/store/f0xyp0casjb7mfvkdij1chy9n9n6g68l-notmuch-0.39/lib in ldconfig... No (will set RPATH)
Checking for canonicalize_file_name... Yes.
Checking for getline... Yes.
Checking for strcasestr... Yes.
Checking for strsep... Yes.
Checking for timegm... Yes.
Checking for 64 bit time_t... Yes.
Checking for dirent.d_type... Yes.
Checking for standard version of getpwuid_r... Yes.
Checking for standard version of asctime_r... Yes.
Checking for rpath support... Yes.
Checking for -Wl,--as-needed... Yes.
Checking for -Wl,--no-undefined... Yes.
Checking for available C++ compiler warning flags... 
	-Wall -Wextra -Wwrite-strings
Checking for available C compiler warning flags... 
	-Wall -Wextra -Wwrite-strings -Wmissing-declarations

All required packages were found. You may now run the following
commands to compile and install notmuch:

	make
	sudo make install

Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12 SHELL=/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash V=1
echo 0.39 > version.stamp
emacs --quick --directory emacs -batch -l make-deps.el \
	-f batch-make-deps emacs/notmuch-lib.el emacs/notmuch-compat.el emacs/notmuch-parser.el emacs/notmuch.el emacs/notmuch-query.el emacs/notmuch-show.el emacs/notmuch-tree.el emacs/notmuch-wash.el emacs/notmuch-hello.el emacs/notmuch-mua.el emacs/notmuch-address.el emacs/notmuch-maildir-fcc.el emacs/notmuch-message.el emacs/notmuch-crypto.el emacs/notmuch-tag.el emacs/coolj.el emacs/notmuch-print.el emacs/notmuch-version.el emacs/notmuch-jump.el emacs/notmuch-company.el emacs/notmuch-draft.el > emacs/.eldeps.tmp && \
	mv emacs/.eldeps.tmp emacs/.eldeps
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 command-line-arguments.c -o command-line-arguments.o -MD -MP -MF .deps/command-line-arguments.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 debugger.c -o debugger.o -MD -MP -MF .deps/debugger.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 status.c -o status.o -MD -MP -MF .deps/status.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 gmime-filter-reply.c -o gmime-filter-reply.o -MD -MP -MF .deps/gmime-filter-reply.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 hooks.c -o hooks.o -MD -MP -MF .deps/hooks.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 notmuch.c -o notmuch.o -MD -MP -MF .deps/notmuch.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 notmuch-client-init.c -o notmuch-client-init.o -MD -MP -MF .deps/notmuch-client-init.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 notmuch-compact.c -o notmuch-compact.o -MD -MP -MF .deps/notmuch-compact.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 notmuch-config.c -o notmuch-config.o -MD -MP -MF .deps/notmuch-config.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 notmuch-count.c -o notmuch-count.o -MD -MP -MF .deps/notmuch-count.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 notmuch-dump.c -o notmuch-dump.o -MD -MP -MF .deps/notmuch-dump.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 notmuch-insert.c -o notmuch-insert.o -MD -MP -MF .deps/notmuch-insert.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 notmuch-new.c -o notmuch-new.o -MD -MP -MF .deps/notmuch-new.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 notmuch-reindex.c -o notmuch-reindex.o -MD -MP -MF .deps/notmuch-reindex.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 notmuch-reply.c -o notmuch-reply.o -MD -MP -MF .deps/notmuch-reply.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 notmuch-restore.c -o notmuch-restore.o -MD -MP -MF .deps/notmuch-restore.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 notmuch-search.c -o notmuch-search.o -MD -MP -MF .deps/notmuch-search.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 notmuch-setup.c -o notmuch-setup.o -MD -MP -MF .deps/notmuch-setup.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 notmuch-show.c -o notmuch-show.o -MD -MP -MF .deps/notmuch-show.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 notmuch-tag.c -o notmuch-tag.o -MD -MP -MF .deps/notmuch-tag.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 notmuch-time.c -o notmuch-time.o -MD -MP -MF .deps/notmuch-time.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 sprinter-json.c -o sprinter-json.o -MD -MP -MF .deps/sprinter-json.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 sprinter-sexp.c -o sprinter-sexp.o -MD -MP -MF .deps/sprinter-sexp.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 sprinter-text.c -o sprinter-text.o -MD -MP -MF .deps/sprinter-text.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 query-string.c -o query-string.o -MD -MP -MF .deps/query-string.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 mime-node.c -o mime-node.o -MD -MP -MF .deps/mime-node.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 tag-util.c -o tag-util.o -MD -MP -MF .deps/tag-util.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 lib/filenames.c -o lib/filenames.o -MD -MP -MF .deps/lib/filenames.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 lib/string-list.c -o lib/string-list.o -MD -MP -MF .deps/lib/string-list.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 lib/message-file.c -o lib/message-file.o -MD -MP -MF .deps/lib/message-file.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 lib/message-id.c -o lib/message-id.o -MD -MP -MF .deps/lib/message-id.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 lib/messages.c -o lib/messages.o -MD -MP -MF .deps/lib/messages.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 lib/sha1.c -o lib/sha1.o -MD -MP -MF .deps/lib/sha1.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 lib/built-with.c -o lib/built-with.o -MD -MP -MF .deps/lib/built-with.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 lib/string-map.c -o lib/string-map.o -MD -MP -MF .deps/lib/string-map.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 lib/indexopts.c -o lib/indexopts.o -MD -MP -MF .deps/lib/indexopts.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 lib/tags.c -o lib/tags.o -MD -MP -MF .deps/lib/tags.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 lib/database.cc -o lib/database.o -MD -MP -MF .deps/lib/database.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 lib/parse-time-vrp.cc -o lib/parse-time-vrp.o -MD -MP -MF .deps/lib/parse-time-vrp.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 lib/directory.cc -o lib/directory.o -MD -MP -MF .deps/lib/directory.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 lib/index.cc -o lib/index.o -MD -MP -MF .deps/lib/index.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 lib/message.cc -o lib/message.o -MD -MP -MF .deps/lib/message.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 lib/add-message.cc -o lib/add-message.o -MD -MP -MF .deps/lib/add-message.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 lib/message-property.cc -o lib/message-property.o -MD -MP -MF .deps/lib/message-property.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 lib/query.cc -o lib/query.o -MD -MP -MF .deps/lib/query.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 lib/query-fp.cc -o lib/query-fp.o -MD -MP -MF .deps/lib/query-fp.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 lib/config.cc -o lib/config.o -MD -MP -MF .deps/lib/config.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 lib/regexp-fields.cc -o lib/regexp-fields.o -MD -MP -MF .deps/lib/regexp-fields.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 lib/thread.cc -o lib/thread.o -MD -MP -MF .deps/lib/thread.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 lib/thread-fp.cc -o lib/thread-fp.o -MD -MP -MF .deps/lib/thread-fp.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 lib/features.cc -o lib/features.o -MD -MP -MF .deps/lib/features.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 lib/prefix.cc -o lib/prefix.o -MD -MP -MF .deps/lib/prefix.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 lib/open.cc -o lib/open.o -MD -MP -MF .deps/lib/open.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 lib/init.cc -o lib/init.o -MD -MP -MF .deps/lib/init.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 lib/parse-sexp.cc -o lib/parse-sexp.o -MD -MP -MF .deps/lib/parse-sexp.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 lib/sexp-fp.cc -o lib/sexp-fp.o -MD -MP -MF .deps/lib/sexp-fp.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 lib/lastmod-fp.cc -o lib/lastmod-fp.o -MD -MP -MF .deps/lib/lastmod-fp.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 util/xutil.c -o util/xutil.o -MD -MP -MF .deps/util/xutil.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 util/error_util.c -o util/error_util.o -MD -MP -MF .deps/util/error_util.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 util/hex-escape.c -o util/hex-escape.o -MD -MP -MF .deps/util/hex-escape.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 util/string-util.c -o util/string-util.o -MD -MP -MF .deps/util/string-util.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 util/talloc-extra.c -o util/talloc-extra.o -MD -MP -MF .deps/util/talloc-extra.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 util/zlib-extra.c -o util/zlib-extra.o -MD -MP -MF .deps/util/zlib-extra.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 util/util.c -o util/util.o -MD -MP -MF .deps/util/util.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 util/gmime-extra.c -o util/gmime-extra.o -MD -MP -MF .deps/util/gmime-extra.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 util/crypto.c -o util/crypto.o -MD -MP -MF .deps/util/crypto.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 util/repair.c -o util/repair.o -MD -MP -MF .deps/util/repair.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 util/path-util.c -o util/path-util.o -MD -MP -MF .deps/util/path-util.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 util/unicode-util.c -o util/unicode-util.o -MD -MP -MF .deps/util/unicode-util.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 parse-time-string/parse-time-string.c -o parse-time-string/parse-time-string.o -MD -MP -MF .deps/parse-time-string/parse-time-string.d
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/notmuch-lib.el emacs/notmuch-lib.rsti
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/notmuch-compat.el emacs/notmuch-compat.rsti
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/notmuch-parser.el emacs/notmuch-parser.rsti
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/notmuch.el emacs/notmuch.rsti
Loading /build/notmuch-0.39/emacs/notmuch-lib.el (source)...
Loading /build/notmuch-0.39/emacs/notmuch-compat.el (source)...
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/notmuch-query.el emacs/notmuch-query.rsti
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/notmuch-show.el emacs/notmuch-show.rsti
Loading /build/notmuch-0.39/emacs/notmuch-parser.el (source)...
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/notmuch-tree.el emacs/notmuch-tree.rsti
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/notmuch-wash.el emacs/notmuch-wash.rsti
Loading /build/notmuch-0.39/emacs/notmuch.el (source)...
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/notmuch-hello.el emacs/notmuch-hello.rsti
Loading /build/notmuch-0.39/emacs/notmuch-query.el (source)...
Loading /build/notmuch-0.39/emacs/notmuch-show.el (source)...
Loading /build/notmuch-0.39/emacs/notmuch-tree.el (source)...
Loading /build/notmuch-0.39/emacs/notmuch-wash.el (source)...
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/notmuch-mua.el emacs/notmuch-mua.rsti
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/notmuch-address.el emacs/notmuch-address.rsti
Loading /build/notmuch-0.39/emacs/notmuch-hello.el (source)...
Loading /build/notmuch-0.39/emacs/notmuch-mua.el (source)...
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/notmuch-maildir-fcc.el emacs/notmuch-maildir-fcc.rsti
Loading /build/notmuch-0.39/emacs/notmuch-address.el (source)...
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/notmuch-message.el emacs/notmuch-message.rsti
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/notmuch-crypto.el emacs/notmuch-crypto.rsti
Loading /build/notmuch-0.39/emacs/notmuch-maildir-fcc.el (source)...
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/notmuch-tag.el emacs/notmuch-tag.rsti
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/coolj.el emacs/coolj.rsti
Loading /build/notmuch-0.39/emacs/notmuch-message.el (source)...
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/notmuch-print.el emacs/notmuch-print.rsti
Loading /build/notmuch-0.39/emacs/notmuch-crypto.el (source)...
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/notmuch-version.el emacs/notmuch-version.rsti
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/notmuch-jump.el emacs/notmuch-jump.rsti
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/notmuch-company.el emacs/notmuch-company.rsti
Loading /build/notmuch-0.39/emacs/notmuch-tag.el (source)...
emacs --quick -batch -L emacs -l rstdoc -f rstdoc-batch-extract emacs/notmuch-draft.el emacs/notmuch-draft.rsti
Loading /build/notmuch-0.39/emacs/coolj.el (source)...
echo "PROJECT_NAME = \"Notmuch 0.39\"" > doc/config.dox
echo "INPUT=./lib/notmuch.h" >> doc/config.dox
cp notmuch-git.py notmuch-git
chmod ugo+x notmuch-git
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/notmuch-compat.el
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/notmuch-version.el
Loading /build/notmuch-0.39/emacs/notmuch-print.el (source)...
Loading /build/notmuch-0.39/emacs/notmuch-version.el (source)...
Loading /build/notmuch-0.39/emacs/notmuch-jump.el (source)...
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/notmuch-parser.el
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/coolj.el
Loading /build/notmuch-0.39/emacs/notmuch-company.el (source)...
ar rcs util/libnotmuch_util.a util/xutil.o util/error_util.o util/hex-escape.o util/string-util.o util/talloc-extra.o util/zlib-extra.o util/util.o util/gmime-extra.o util/crypto.o util/repair.o util/path-util.o util/unicode-util.o
ar rcs parse-time-string/libparse-time-string.a parse-time-string/parse-time-string.o
mkdir -p doc/_build/man/man3
doxygen ./doc/doxygen.cfg
warning: Tag 'COLS_IN_ALPHA_INDEX' at line 129 of file './doc/doxygen.cfg' has become obsolete.
         To avoid this warning please remove this line from your configuration file or upgrade it using "doxygen -u"
warning: Tag 'HTML_TIMESTAMP' at line 145 of file './doc/doxygen.cfg' has become obsolete.
         To avoid this warning please remove this line from your configuration file or upgrade it using "doxygen -u"
warning: Tag 'FORMULA_TRANSPARENT' at line 176 of file './doc/doxygen.cfg' has become obsolete.
         To avoid this warning please remove this line from your configuration file or upgrade it using "doxygen -u"
warning: Tag 'LATEX_SOURCE_CODE' at line 206 of file './doc/doxygen.cfg' has become obsolete.
         To avoid this warning please remove this line from your configuration file or upgrade it using "doxygen -u"
warning: Tag 'CLASS_DIAGRAMS' at line 269 of file './doc/doxygen.cfg' has become obsolete.
         To avoid this warning please remove this line from your configuration file or upgrade it using "doxygen -u"
warning: Tag 'DOT_FONTNAME' at line 273 of file './doc/doxygen.cfg' has become obsolete.
         To avoid this warning please remove this line from your configuration file or upgrade it using "doxygen -u"
warning: Tag 'DOT_FONTSIZE' at line 274 of file './doc/doxygen.cfg' has become obsolete.
         To avoid this warning please remove this line from your configuration file or upgrade it using "doxygen -u"
warning: Tag 'DOT_TRANSPARENT' at line 295 of file './doc/doxygen.cfg' has become obsolete.
         To avoid this warning please remove this line from your configuration file or upgrade it using "doxygen -u"
warning: Changing CLASS_GRAPH option to TEXT because obsolete option CLASS_DIAGRAM was found and set to NO.
Loading /build/notmuch-0.39/emacs/notmuch-draft.el (source)...
/build/notmuch-0.39/lib/notmuch.h:987: warning: Member notmuch_query_syntax_t (enumeration) of group notmuch is not documented.
ln -s notmuch-git nmbug
/build/notmuch-0.39/lib/notmuch.h:993: warning: Member notmuch_query_create_with_syntax(notmuch_database_t *database, const char *query_string, notmuch_query_syntax_t syntax, notmuch_query_t **output) (function) of group notmuch is not documented.
rm -f doc/_build/man/man3/_*.3
perl -pi -e 's/^[.]RI "\\fI/.RI "\\fP/' doc/_build/man/man3/notmuch.3

In toplevel form:
emacs/notmuch-version.el:1:1: Warning: file has no `lexical-binding' directive on its first line
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/notmuch-lib.el
touch docstring.stamp
env LD_LIBRARY_PATH=/build/notmuch-0.39/lib sphinx-build -b man -d doc/_build/man_doctrees -q ./doc doc/_build/man
env LD_LIBRARY_PATH=/build/notmuch-0.39/lib sphinx-build -b texinfo -d doc/_build/texinfo_doctrees -q ./doc doc/_build/texinfo

In toplevel form:
emacs/notmuch-lib.el:118:12: Warning: custom-declare-variable `notmuch-poll-script' docstring has wrong usage of unescaped single quotes (use \=' or different quoting such as `...')
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/notmuch-tag.el
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/notmuch-wash.el
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/notmuch-company.el
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/notmuch-maildir-fcc.el
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/notmuch-crypto.el
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/notmuch-print.el
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/notmuch-query.el

In notmuch-company:
emacs/notmuch-company.el:79:64: Warning: `point-at-bol' is an obsolete function (as of 29.1); use `line-beginning-position' or `pos-bol' instead.
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/notmuch-address.el
ar rcs lib/libnotmuch.a lib/filenames.o lib/string-list.o lib/message-file.o lib/message-id.o lib/messages.o lib/sha1.o lib/built-with.o lib/string-map.o lib/indexopts.o lib/tags.o lib/database.o lib/parse-time-vrp.o lib/directory.o lib/index.o lib/message.o lib/add-message.o lib/message-property.o lib/query.o lib/query-fp.o lib/config.o lib/regexp-fields.o lib/thread.o lib/thread-fp.o lib/features.o lib/prefix.o lib/open.o lib/init.o lib/parse-sexp.o lib/sexp-fp.o lib/lastmod-fp.o
g++ lib/filenames.o lib/string-list.o lib/message-file.o lib/message-id.o lib/messages.o lib/sha1.o lib/built-with.o lib/string-map.o lib/indexopts.o lib/tags.o lib/database.o lib/parse-time-vrp.o lib/directory.o lib/index.o lib/message.o lib/add-message.o lib/message-property.o lib/query.o lib/query-fp.o lib/config.o lib/regexp-fields.o lib/thread.o lib/thread-fp.o lib/features.o lib/prefix.o lib/open.o lib/init.o lib/parse-sexp.o lib/sexp-fp.o lib/lastmod-fp.o  -Wl,--as-needed -L/nix/store/wq03mdhr0zqk5cclqi6xgshx2kl5glif-gmime-3.2.15/lib -L/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib -lgmime-3.0 -lgio-2.0 -lgobject-2.0 -lglib-2.0 -L/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/lib -Wl,-rpath,/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/lib -ltalloc -L/nix/store/jk27jlxfsljcmz4jgxkxkmrc1hjgmq1p-zlib-1.3.1/lib -lz -L/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/lib -lxapian -L/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/lib -lsexp -shared -Wl,--version-script=./lib/notmuch.sym,-soname=libnotmuch.so.5 -Wl,--no-undefined -o lib/libnotmuch.so.5.6.0 util/libnotmuch_util.a parse-time-string/libparse-time-string.a
g++ command-line-arguments.o debugger.o status.o gmime-filter-reply.o hooks.o notmuch.o notmuch-client-init.o notmuch-compact.o notmuch-config.o notmuch-count.o notmuch-dump.o notmuch-insert.o notmuch-new.o notmuch-reindex.o notmuch-reply.o notmuch-restore.o notmuch-search.o notmuch-setup.o notmuch-show.o notmuch-tag.o notmuch-time.o sprinter-json.o sprinter-sexp.o sprinter-text.o query-string.o mime-node.o tag-util.o lib/libnotmuch.a util/libnotmuch_util.a parse-time-string/libparse-time-string.a  -Wl,--as-needed -L/nix/store/wq03mdhr0zqk5cclqi6xgshx2kl5glif-gmime-3.2.15/lib -L/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib -lgmime-3.0 -lgio-2.0 -lgobject-2.0 -lglib-2.0 -L/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/lib -Wl,-rpath,/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/lib -ltalloc -L/nix/store/jk27jlxfsljcmz4jgxkxkmrc1hjgmq1p-zlib-1.3.1/lib -lz -L/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/lib -lxapian -L/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/lib -lsexp -o notmuch
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/notmuch-message.el
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/notmuch-draft.el
ln -sf libnotmuch.so.5.6.0 lib/libnotmuch.so.5
ln -sf libnotmuch.so.5.6.0 lib/libnotmuch.so
gcc command-line-arguments.o debugger.o status.o gmime-filter-reply.o hooks.o notmuch.o notmuch-client-init.o notmuch-compact.o notmuch-config.o notmuch-count.o notmuch-dump.o notmuch-insert.o notmuch-new.o notmuch-reindex.o notmuch-reply.o notmuch-restore.o notmuch-search.o notmuch-setup.o notmuch-show.o notmuch-tag.o notmuch-time.o sprinter-json.o sprinter-sexp.o sprinter-text.o query-string.o mime-node.o tag-util.o -Lutil -lnotmuch_util -Llib -lnotmuch  -Wl,--enable-new-dtags -Wl,-rpath,/nix/store/f0xyp0casjb7mfvkdij1chy9n9n6g68l-notmuch-0.39/lib -Wl,--as-needed -L/nix/store/wq03mdhr0zqk5cclqi6xgshx2kl5glif-gmime-3.2.15/lib -L/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib -lgmime-3.0 -lgio-2.0 -lgobject-2.0 -lglib-2.0 -L/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/lib -Wl,-rpath,/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/lib -ltalloc -L/nix/store/jk27jlxfsljcmz4jgxkxkmrc1hjgmq1p-zlib-1.3.1/lib -lz -o notmuch-shared
cd bindings/ruby && \
	EXTRA_LDFLAGS="-Wl,--no-undefined" \
	LIBNOTMUCH="../../lib/libnotmuch.so" \
	NOTMUCH_SRCDIR='/build/notmuch-0.39' \
	ruby extconf.rb --vendor
creating Makefile
make -C bindings/ruby  && touch bindings/ruby.stamp
make[1]: Entering directory '/build/notmuch-0.39/bindings/ruby'
gcc -I. -I/build/notmuch-0.39/lib -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/x86_64-linux -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/ruby/backward -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0 -I.   -fPIC -O3 -fPIC  -o database.o -c database.c
gcc -I. -I/build/notmuch-0.39/lib -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/x86_64-linux -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/ruby/backward -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0 -I.   -fPIC -O3 -fPIC  -o directory.o -c directory.c
gcc -I. -I/build/notmuch-0.39/lib -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/x86_64-linux -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/ruby/backward -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0 -I.   -fPIC -O3 -fPIC  -o filenames.o -c filenames.c
gcc -I. -I/build/notmuch-0.39/lib -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/x86_64-linux -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/ruby/backward -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0 -I.   -fPIC -O3 -fPIC  -o init.o -c init.c
gcc -I. -I/build/notmuch-0.39/lib -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/x86_64-linux -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/ruby/backward -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0 -I.   -fPIC -O3 -fPIC  -o message.o -c message.c
gcc -I. -I/build/notmuch-0.39/lib -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/x86_64-linux -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/ruby/backward -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0 -I.   -fPIC -O3 -fPIC  -o messages.o -c messages.c
gcc -I. -I/build/notmuch-0.39/lib -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/x86_64-linux -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/ruby/backward -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0 -I.   -fPIC -O3 -fPIC  -o query.o -c query.c
gcc -I. -I/build/notmuch-0.39/lib -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/x86_64-linux -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/ruby/backward -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0 -I.   -fPIC -O3 -fPIC  -o status.o -c status.c
gcc -I. -I/build/notmuch-0.39/lib -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/x86_64-linux -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/ruby/backward -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0 -I.   -fPIC -O3 -fPIC  -o tags.o -c tags.c
gcc -I. -I/build/notmuch-0.39/lib -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/x86_64-linux -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/ruby/backward -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0 -I.   -fPIC -O3 -fPIC  -o thread.o -c thread.c
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/notmuch-mua.el
gcc -I. -I/build/notmuch-0.39/lib -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/x86_64-linux -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0/ruby/backward -I/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/include/ruby-3.3.0 -I.   -fPIC -O3 -fPIC  -o threads.o -c threads.c
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/notmuch-show.el
rm -f notmuch.so
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/notmuch-hello.el
gcc -shared -o notmuch.so database.o directory.o filenames.o init.o message.o messages.o query.o status.o tags.o thread.o threads.o -L. -L/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/lib -Wl,-rpath,/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/lib -L. -fstack-protector-strong -rdynamic -Wl,-export-dynamic -Wl,--no-as-needed -Wl,--no-undefined -Wl,--compress-debug-sections=zlib   ../../lib/libnotmuch.so -Wl,-rpath,/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/lib -L/nix/store/qbip6w3k4dknaiqx3p3mwq5g8igh0sws-ruby-3.3.7/lib -lruby-3.3.7  -lm -lpthread  -lc -ltalloc
make[1]: Leaving directory '/build/notmuch-0.39/bindings/ruby'

In end of data:
emacs/notmuch-hello.el:503:18: Warning: the function `notmuch-search-format-buffer-name' is not known to be defined.
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/notmuch-jump.el
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/notmuch-tree.el

In notmuch-tree-mode:
emacs/notmuch-tree.el:1094:9: Warning: reference to free variable `notmuch-hl-line'
emacs/notmuch-tree.el:1100:9: Warning: reference to free variable `notmuch-tree-outline-enabled'

In notmuch-tree-process-sentinel:
emacs/notmuch-tree.el:1127:22: Warning: reference to free variable `notmuch-hl-line'

In notmuch-tree-process-filter:
emacs/notmuch-tree.el:1146:15: Warning: reference to free variable `notmuch-hl-line'

In notmuch-tree-outline--set-visibility:
emacs/notmuch-tree.el:1372:14: Warning: reference to free variable `notmuch-tree-outline-mode'

In end of data:
emacs/notmuch-tree.el:1426:6: Warning: the function `outline-show-subtree' is not known to be defined.
emacs/notmuch-tree.el:1424:6: Warning: the function `outline-hide-sublevels' is not known to be defined.
emacs/notmuch-tree.el:1423:8: Warning: the function `outline-previous-heading' is not known to be defined.
emacs/notmuch-tree.el:1411:13: Warning: the function `outline-next-visible-heading' is not known to be defined.
emacs/notmuch-tree.el:1405:53: Warning: the function `outline-show-branches' is not known to be defined.
emacs/notmuch-tree.el:1404:13: Warning: the function `outline-forward-same-level' is not known to be defined.
emacs/notmuch-tree.el:1403:15: Warning: the function `outline-backward-same-level' is not known to be defined.
emacs/notmuch-tree.el:1375:18: Warning: the function `outline-hide-body' is not known to be defined.
emacs/notmuch-tree.el:1293:25: Warning: the function `notmuch-group-disjunctive-query-string' is not known to be defined.
emacs/notmuch-tree.el:1257:16: Warning: the function `notmuch-search-buffer-title' is not known to be defined.
emacs/notmuch-tree.el:1128:14: Warning: the function `notmuch-hl-line-mode' is not known to be defined.
emacs --quick --directory emacs -batch -f batch-byte-compile emacs/notmuch.el
[91m/build/notmuch-0.39/doc/index.rst:8: WARNING: toctree contains reference to excluded document 'python-bindings' [toc.excluded][39;49;00m
[91m/build/notmuch-0.39/doc/index.rst:8: WARNING: toctree contains reference to excluded document 'python-bindings' [toc.excluded][39;49;00m
for section in 1 5 7; do \
    mkdir -p doc/_build/man/man${section}; \
    mv doc/_build/man/*.${section} doc/_build/man/man${section}; \
done
touch doc/_build/.roff.stamp
rm -f doc/_build/man/man1/notmuch-address.1.gz && gzip --no-name --stdout doc/_build/man/man1/notmuch-address.1 doc/_build/.roff.stamp > doc/_build/man/man1/notmuch-address.1.gz
rm -f doc/_build/man/man1/notmuch-compact.1.gz && gzip --no-name --stdout doc/_build/man/man1/notmuch-compact.1 doc/_build/.roff.stamp > doc/_build/man/man1/notmuch-compact.1.gz
rm -f doc/_build/man/man1/notmuch-config.1.gz && gzip --no-name --stdout doc/_build/man/man1/notmuch-config.1 doc/_build/.roff.stamp > doc/_build/man/man1/notmuch-config.1.gz
rm -f doc/_build/man/man1/notmuch-count.1.gz && gzip --no-name --stdout doc/_build/man/man1/notmuch-count.1 doc/_build/.roff.stamp > doc/_build/man/man1/notmuch-count.1.gz
rm -f doc/_build/man/man1/notmuch-dump.1.gz && gzip --no-name --stdout doc/_build/man/man1/notmuch-dump.1 doc/_build/.roff.stamp > doc/_build/man/man1/notmuch-dump.1.gz
rm -f doc/_build/man/man1/notmuch-emacs-mua.1.gz && gzip --no-name --stdout doc/_build/man/man1/notmuch-emacs-mua.1 doc/_build/.roff.stamp > doc/_build/man/man1/notmuch-emacs-mua.1.gz
rm -f doc/_build/man/man1/notmuch-git.1.gz && gzip --no-name --stdout doc/_build/man/man1/notmuch-git.1 doc/_build/.roff.stamp > doc/_build/man/man1/notmuch-git.1.gz
rm -f doc/_build/man/man1/notmuch-insert.1.gz && gzip --no-name --stdout doc/_build/man/man1/notmuch-insert.1 doc/_build/.roff.stamp > doc/_build/man/man1/notmuch-insert.1.gz
rm -f doc/_build/man/man1/notmuch-new.1.gz && gzip --no-name --stdout doc/_build/man/man1/notmuch-new.1 doc/_build/.roff.stamp > doc/_build/man/man1/notmuch-new.1.gz
rm -f doc/_build/man/man1/notmuch-reindex.1.gz && gzip --no-name --stdout doc/_build/man/man1/notmuch-reindex.1 doc/_build/.roff.stamp > doc/_build/man/man1/notmuch-reindex.1.gz
rm -f doc/_build/man/man1/notmuch-reply.1.gz && gzip --no-name --stdout doc/_build/man/man1/notmuch-reply.1 doc/_build/.roff.stamp > doc/_build/man/man1/notmuch-reply.1.gz
rm -f doc/_build/man/man1/notmuch-restore.1.gz && gzip --no-name --stdout doc/_build/man/man1/notmuch-restore.1 doc/_build/.roff.stamp > doc/_build/man/man1/notmuch-restore.1.gz
rm -f doc/_build/man/man1/notmuch-search.1.gz && gzip --no-name --stdout doc/_build/man/man1/notmuch-search.1 doc/_build/.roff.stamp > doc/_build/man/man1/notmuch-search.1.gz
rm -f doc/_build/man/man1/notmuch-show.1.gz && gzip --no-name --stdout doc/_build/man/man1/notmuch-show.1 doc/_build/.roff.stamp > doc/_build/man/man1/notmuch-show.1.gz
rm -f doc/_build/man/man1/notmuch-tag.1.gz && gzip --no-name --stdout doc/_build/man/man1/notmuch-tag.1 doc/_build/.roff.stamp > doc/_build/man/man1/notmuch-tag.1.gz
rm -f doc/_build/man/man1/notmuch.1.gz && gzip --no-name --stdout doc/_build/man/man1/notmuch.1 doc/_build/.roff.stamp > doc/_build/man/man1/notmuch.1.gz
rm -f doc/_build/man/man1/nmbug.1.gz && gzip --no-name --stdout doc/_build/man/man1/nmbug.1 doc/_build/.roff.stamp > doc/_build/man/man1/nmbug.1.gz
rm -f doc/_build/man/man1/notmuch-setup.1.gz && gzip --no-name --stdout doc/_build/man/man1/notmuch-setup.1 doc/_build/.roff.stamp > doc/_build/man/man1/notmuch-setup.1.gz
rm -f doc/_build/man/man5/notmuch-hooks.5.gz && gzip --no-name --stdout doc/_build/man/man5/notmuch-hooks.5 doc/_build/.roff.stamp > doc/_build/man/man5/notmuch-hooks.5.gz
rm -f doc/_build/man/man7/notmuch-properties.7.gz && gzip --no-name --stdout doc/_build/man/man7/notmuch-properties.7 doc/_build/.roff.stamp > doc/_build/man/man7/notmuch-properties.7.gz
rm -f doc/_build/man/man7/notmuch-search-terms.7.gz && gzip --no-name --stdout doc/_build/man/man7/notmuch-search-terms.7 doc/_build/.roff.stamp > doc/_build/man/man7/notmuch-search-terms.7.gz
rm -f doc/_build/man/man7/notmuch-sexp-queries.7.gz && gzip --no-name --stdout doc/_build/man/man7/notmuch-sexp-queries.7 doc/_build/.roff.stamp > doc/_build/man/man7/notmuch-sexp-queries.7.gz
rm -f doc/_build/man/man3/notmuch.3.gz && gzip --no-name --stdout doc/_build/man/man3/notmuch.3 doc/_build/.roff.stamp > doc/_build/man/man3/notmuch.3.gz
touch doc/_build/.texi.stamp
make -C doc/_build/texinfo info
make[1]: Entering directory '/build/notmuch-0.39/doc/_build/texinfo'
makeinfo --no-split -o 'nmbug.info' 'nmbug.texi'
makeinfo --no-split -o 'notmuch-address.info' 'notmuch-address.texi'
makeinfo --no-split -o 'notmuch-compact.info' 'notmuch-compact.texi'
makeinfo --no-split -o 'notmuch-config.info' 'notmuch-config.texi'
makeinfo --no-split -o 'notmuch-count.info' 'notmuch-count.texi'
makeinfo --no-split -o 'notmuch-dump.info' 'notmuch-dump.texi'
makeinfo --no-split -o 'notmuch-emacs-mua.info' 'notmuch-emacs-mua.texi'
makeinfo --no-split -o 'notmuch-emacs.info' 'notmuch-emacs.texi'
makeinfo --no-split -o 'notmuch-git.info' 'notmuch-git.texi'
makeinfo --no-split -o 'notmuch-hooks.info' 'notmuch-hooks.texi'
makeinfo --no-split -o 'notmuch-insert.info' 'notmuch-insert.texi'
makeinfo --no-split -o 'notmuch-new.info' 'notmuch-new.texi'
makeinfo --no-split -o 'notmuch-properties.info' 'notmuch-properties.texi'
makeinfo --no-split -o 'notmuch-reindex.info' 'notmuch-reindex.texi'
makeinfo --no-split -o 'notmuch-reply.info' 'notmuch-reply.texi'
makeinfo --no-split -o 'notmuch-restore.info' 'notmuch-restore.texi'
makeinfo --no-split -o 'notmuch-search-terms.info' 'notmuch-search-terms.texi'
makeinfo --no-split -o 'notmuch-search.info' 'notmuch-search.texi'
makeinfo --no-split -o 'notmuch-setup.info' 'notmuch-setup.texi'
makeinfo --no-split -o 'notmuch-sexp-queries.info' 'notmuch-sexp-queries.texi'
makeinfo --no-split -o 'notmuch-show.info' 'notmuch-show.texi'
makeinfo --no-split -o 'notmuch-tag.info' 'notmuch-tag.texi'
makeinfo --no-split -o 'notmuch.info' 'notmuch.texi'
make[1]: Leaving directory '/build/notmuch-0.39/doc/_build/texinfo'
touch doc/_build/.info.stamp
make[1]: Nothing to be done for 'all'.

Compilation of notmuch is now complete. You can install notmuch with:

	make install

Note that depending on the prefix to which you are installing
you may need root permission (such as "sudo make install").
See "./configure --help" for help on setting an alternate prefix.
patching script interpreter paths in notmuch-git
notmuch-git: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/bin/python3"
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: -j12 SHELL=/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash V=1 VERBOSE=y test
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 test/arg-test.c -o test/arg-test.o -MD -MP -MF .deps/test/arg-test.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 test/hex-xcode.c -o test/hex-xcode.o -MD -MP -MF .deps/test/hex-xcode.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 test/database-test.c -o test/database-test.o -MD -MP -MF .deps/test/database-test.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 test/parse-time.c -o test/parse-time.o -MD -MP -MF .deps/test/parse-time.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 test/smtp-dummy.c -o test/smtp-dummy.o -MD -MP -MF .deps/test/smtp-dummy.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 test/random-corpus.c -o test/random-corpus.o -MD -MP -MF .deps/test/random-corpus.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 test/symbol-test.cc -o test/symbol-test.o -MD -MP -MF .deps/test/symbol-test.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 test/make-db-version.cc -o test/make-db-version.o -MD -MP -MF .deps/test/make-db-version.d
g++ -c -Wall -Wextra -Wwrite-strings -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I. -fvisibility-inlines-hidden  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -I/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/include -g -O2 test/ghost-report.cc -o test/ghost-report.o -MD -MP -MF .deps/test/ghost-report.d
gcc -c -DNOTMUCH_VERSION=0.39 -Wall -Wextra -Wwrite-strings -Wmissing-declarations -I./util -I./compat -I./lib -fPIC -fvisibility=hidden -I./parse-time-string -I.  -D_LARGEFILE64_SOURCE -I/nix/store/1k9bl1553lcn007vblq5jp673cx1br1k-gmime-3.2.15-dev/include/gmime-3.0 -I/nix/store/2ninz2k4l2d549zmg103ic7zggw27l8s-gpgme-1.24.2-dev/include -I/nix/store/55pag0hpbl09vkvazav7l2bqjbw1mfr4-libgpg-error-1.51-dev/include -I/nix/store/9gz68qswr8a65q2p3fbj2dml9jjbhvgn-libidn2-2.3.8-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/include -I/nix/store/p7mdvqshvv4lihh2lhchhjcjrij6mir0-zlib-1.3.1-dev/include -DHAVE_VALGRIND=0  -DHAVE_SFSEXP=1 -I/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/include/sfsexp -DHAVE_GETLINE=1 -DWITH_EMACS=1 -DHAVE_CANONICALIZE_FILE_NAME=1 -DHAVE_STRCASESTR=1 -DHAVE_STRSEP=1 -DHAVE_TIMEGM=1 -DHAVE_D_TYPE=1 -DSTD_GETPWUID=1 -DSTD_ASCTIME=1 -DSILENCE_XAPIAN_DEPRECATION_WARNINGS -DHAVE_XAPIAN_DB_RETRY_LOCK=1 -g -O2 test/message-id-parse.c -o test/message-id-parse.o -MD -MP -MF .deps/test/message-id-parse.d
gcc test/arg-test.o command-line-arguments.o util/libnotmuch_util.a -o test/arg-test 
gcc test/smtp-dummy.o -o test/smtp-dummy 
gcc test/parse-time.o parse-time-string/parse-time-string.o -o test/parse-time 
gcc test/hex-xcode.o command-line-arguments.o util/libnotmuch_util.a -o test/hex-xcode  -L/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/lib -Wl,-rpath,/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/lib -ltalloc
g++ test/random-corpus.o test/database-test.o notmuch-config.o status.o command-line-arguments.o lib/libnotmuch.a util/libnotmuch_util.a parse-time-string/libparse-time-string.a -o test/random-corpus  -L/nix/store/wq03mdhr0zqk5cclqi6xgshx2kl5glif-gmime-3.2.15/lib -L/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib -lgmime-3.0 -lgio-2.0 -lgobject-2.0 -lglib-2.0 -L/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/lib -Wl,-rpath,/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/lib -ltalloc -L/nix/store/jk27jlxfsljcmz4jgxkxkmrc1hjgmq1p-zlib-1.3.1/lib -lz -L/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/lib -lxapian -L/nix/store/3xq5fk7704vwqay5r9pcff3k4vgd5iqd-sfsexp-1.4.1/lib -lsexp
gcc test/message-id-parse.o lib/libnotmuch.a util/libnotmuch_util.a -o test/message-id-parse  -L/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/lib -Wl,-rpath,/nix/store/v90qm51pi6mc82ikav4dksm8x8wcmgbv-talloc-2.4.3/lib -ltalloc
g++ test/symbol-test.o lib/libnotmuch.so -o test/symbol-test  -Llib -lnotmuch -L/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/lib -lxapian
g++ test/ghost-report.o -o test/ghost-report  -L/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/lib -lxapian
g++ test/make-db-version.o -o test/make-db-version  -L/nix/store/h7b8w8krkac3rvjg4xj8j1m1hdryjp0d-xapian-1.4.27/lib -lxapian
INFO: using 2m timeout for tests

T000-basic: Testing the test framework itself.
 PASS   success is reported like this
 PASS   test runs if prerequisite is satisfied
 PASS   tests clean up after themselves
 PASS   tests clean up even after a failure
 PASS   failure to clean up causes the test to fail
 PASS   Ensure that test output is suppressed unless the test fails
 PASS   Ensure that -v does not suppress test output
 PASS   test that mail store was created
 PASS   mail store should be empty
 PASS   NOTMUCH_CONFIG is set and points to an existing file
 PASS   PATH is set to build directory
 PASS   notmuch is compiled with debugging symbols

T010-help-test: Testing online help
 PASS   notmuch --help
 PASS   notmuch help
 PASS   notmuch --version
 PASS   notmuch --help tag
 PASS   notmuch help tag

T020-compact: Testing "notmuch compact"
 PASS   Running compact
 PASS   Compact preserves database
 PASS   Restoring Backup
 PASS   Checking restored backup

T030-config: Testing "notmuch config"
 PASS   Get string value
 PASS   Get list value
 PASS   Set string value
 PASS   Set string value again
 PASS   Set list value
 PASS   Set list value again
 PASS   Remove key
 PASS   Remove non-existent key
 PASS   List all items
 BROKEN Round trip config item with leading spaces
	--- T030-config.10.expected	2025-04-16 21:45:38.510501859 +0000
	+++ T030-config.10.output	2025-04-16 21:45:38.510501859 +0000
	@@ -1 +1 @@
	-  thing
	+thing
 BROKEN Round trip config item with leading tab
	--- T030-config.11.expected	2025-04-16 21:45:38.530502098 +0000
	+++ T030-config.11.output	2025-04-16 21:45:38.530502098 +0000
	@@ -1 +1 @@
	-	thing
	+thing
 PASS   Round trip config item with embedded tab
 PASS   Round trip config item with embedded backslash
 PASS   Round trip config item with embedded NL/CR
 PASS   Top level --config=FILE option
 PASS   Top level --config:FILE option
 PASS   Top level --config<space>FILE option
 PASS   Top level --config=FILE option changed the right file
 PASS   Read config file through a symlink
 PASS   Write config file through a symlink
 PASS   Writing config file through symlink follows symlink
 PASS   Round trip arbitrary key
 PASS   Clear arbitrary key
 PASS   Absolute database path returned
 PASS   Relative database path expanded
 PASS   Add config to database
 PASS   Roundtrip config to/from database
 PASS   set built_with.* yields error
 PASS   get built_with.{compact,field_processor} prints true
 PASS   get built_with.nonexistent prints false
 PASS   Bad utf8 reported as error
 PASS   Specific error message about bad utf8

T035-read-config: Testing Various options for reading configuration
 PASS   count with saved query from config file
 PASS   count with saved query from config file (xdg)
 PASS   count with saved query from config file (xdg+profile)
 PASS   dump with saved query from config file
 PASS   dump with saved query from config file (xdg)
 PASS   dump with saved query from config file (xdg+profile)
 PASS   restore with xdg config
 PASS   restore with xdg+profile config
 PASS   Insert message with custom new.tags (xdg)
 PASS   Insert message with custom new.tags (xdg+profile)
 PASS   reindex with saved query from config file
 PASS   reindex with saved query from config file (xdg)
 PASS   reindex with saved query from config file (xdg+profile)
 PASS   reply with saved query from config file
 PASS   reply with saved query from config file (xdg)
 PASS   reply with saved query from config file (xdg+profile)
 PASS   search with alternate config
 PASS   search with saved query from config file
 PASS   search with saved query from config file (xdg)
 PASS   search with saved query from config file (xdg + profile)
 PASS   address: saved query from config file
 PASS   address: saved query from config file (xdg)
 PASS   address: saved query from config file (xdg+profile)
 PASS   show with alternate config
 PASS   show with alternate config (xdg)
 PASS   show with alternate config (xdg+profile)
 PASS   tag with saved query from config file
 PASS   tag with saved query from config file (xdg)
 PASS   tag with saved query from config file (xdg+profile)
 PASS   running compact (xdg)
 PASS   running compact (xdg + profile)
 PASS   run notmuch-new (xdg)
 PASS   run notmuch-new (xdg + profile)

T040-setup: Testing "notmuch setup"
 PASS   Notmuch new without a config suggests notmuch setup
 PASS   Create a new config interactively
 PASS   setup consistent with config-set for single items
 PASS   notmuch with a config but without a database suggests notmuch new

T050-new: Testing "notmuch new" in several variations
 PASS   No new messages
 PASS   Single new message
 PASS   Single message (full-scan)
 PASS   Multiple new messages
 PASS   Multiple new messages (full-scan)
 PASS   No new messages (non-empty DB)
 PASS   No new messages (full-scan)
 PASS   New directories
 PASS   Alternate inode order
 PASS   Message moved in
 PASS   Renamed message
 PASS   Deleted message
 PASS   Renamed directory
 PASS   Deleted directory
 PASS   New directory (at end of list)
 PASS   Deleted directory (end of list)
 PASS   New symlink to directory
 PASS   New symlink to a file
 PASS   Broken symlink aborts
 PASS   New two-level directory
 PASS   Deleted two-level directory
 PASS   One character directory at top level
 PASS   Support single-message mbox
 PASS   Skip and report non-mail files
 PASS   Ignore files and directories specified in new.ignore
 PASS   Ignore files and directories specified in new.ignore (full-scan)
 PASS   Ignore files and directories specified in new.ignore (multiple occurrences)
 PASS   Don't stop for ignored broken symlinks
 PASS   Ignore files and directories specified in new.ignore (regexp)
 PASS   Quiet: No new mail.
 PASS   Quiet: new, removed and renamed messages.
 PASS   Empty tags in new.tags are ignored
 PASS   leading/trailing whitespace in new.tags is ignored
 PASS   Tags starting with '-' in new.tags are forbidden
 PASS   Invalid tags set exit code
 PASS   .notmuch only ignored at top level
 BROKEN RFC822 group names are indexed
	--- T050-new.37.expected	2025-04-16 21:45:41.012531799 +0000
	+++ T050-new.37.output	2025-04-16 21:45:41.012531799 +0000
	@@ -1 +1 @@
	-msg-030@notmuch-test-suite
	+
 BROKEN Long directory names don't cause rescan
	--- T050-new.38.EXPECTED	2025-04-16 21:45:41.043019824 +0000
	+++ T050-new.38.OUTPUT	2025-04-16 21:45:41.043507015 +0000
	@@ -1,3 +1,4 @@
	-Added 1 new message to the database.
	 No new mail.
	-No new mail. Removed 1 message.
	+Processed 1 file in almost no time.
	+No new mail.
	+No new mail.
add_file: A Xapian exception occurred
A Xapian exception occurred finding/creating a directory: Term too long (> 245): XDDIRENTRY2:zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz.
Note: A fatal error was encountered: A Xapian exception occurred
add_file: A Xapian exception occurred
A Xapian exception occurred finding/creating a directory: Term too long (> 245): XDDIRENTRY2:zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz.
Note: A fatal error was encountered: A Xapian exception occurred
 PASS   Long file names have reasonable diagnostics
 PASS   Xapian exception: read only files
In file included from /nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/assert.h:35,
                 from /build/notmuch-0.39/test/notmuch-test.h:7,
                 from dif-shim.c:1:
/nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/features.h:422:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
 PASS   Handle files vanishing between scandir and add_file
 PASS   Relative database path expanded in new
 PASS   Relative mail root (in db) expanded in new
 PASS   reference loop does not crash
 PASS   reference loop ordered by date

T051-new-renames: Testing "notmuch new" with directory renames
 PASS   Index the messages, round 1
 PASS   Rename folder
 PASS   Rename folder back
 PASS   Files remain the same
 PASS   Index the messages, round 2
 PASS   Rename folder
 PASS   Rename folder back
 PASS   Files remain the same
 PASS   Index the messages, round 3
 PASS   Rename folder
 PASS   Rename folder back
 PASS   Files remain the same
 PASS   Index the messages, round 4
 PASS   Rename folder
 PASS   Rename folder back
 PASS   Files remain the same
 PASS   Index the messages, round 5
 PASS   Rename folder
 PASS   Rename folder back
 PASS   Files remain the same
 PASS   Index the messages, round 6
 PASS   Rename folder
 PASS   Rename folder back
 PASS   Files remain the same
 PASS   Index the messages, round 7
 PASS   Rename folder
 PASS   Rename folder back
 PASS   Files remain the same
 PASS   Index the messages, round 8
 PASS   Rename folder
 PASS   Rename folder back
 PASS   Files remain the same
 PASS   Index the messages, round 9
 PASS   Rename folder
 PASS   Rename folder back
 PASS   Files remain the same
 PASS   Index the messages, round 10
 PASS   Rename folder
 PASS   Rename folder back
 PASS   Files remain the same

T060-count: Testing "notmuch count" for messages and threads
 PASS   message count is the default for notmuch count
 PASS   message count with --output=messages
 PASS   thread count with --output=threads
 PASS   thread count is the default for notmuch search
 PASS   files count
 PASS   files count for a duplicate message-id
 PASS   count with no matching messages
 PASS   count with no matching threads
 PASS   message count is the default for batch count
 PASS   batch message count
 PASS   batch thread count
 PASS   batch message count with input file
 PASS   error message for database open
In file included from /nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/assert.h:35,
                 from /build/notmuch-0.39/test/notmuch-test.h:7,
                 from qsm-shim.c:1:
/nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/features.h:422:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
 PASS   error message from query_search_messages
 PASS   count library function is non-destructive
 PASS   and of exact terms (query=sexp)
 PASS   or of exact terms (query=sexp)
 PASS   starts-with, case-insensitive (query=sexp)
 PASS   query that matches no messages (query=sexp)
 PASS   Compound subquery (query=sexp)

T070-insert: Testing "notmuch insert"
 PASS   Insert zero-length file
 PASS   Insert non-message
 PASS   Database empty so far
 PASS   Insert message
 PASS   Permissions on inserted message should be 0600
 PASS   Insert message adds default tags
 PASS   Insert duplicate message
 PASS   Duplicate message does not change tags
 PASS   Insert message, add tag
 PASS   Insert tagged world-readable message
 PASS   Permissions on inserted world-readable message should be 0644
 PASS   Insert tagged world-readable message with group-only umask
 PASS   Permissions on inserted world-readable message with funny umask should be 0640
 PASS   Insert message, add/remove tags
 PASS   Insert message with default tags stays in new/
 PASS   Insert message with non-maildir synced tags stays in new/
 PASS   Insert message with custom new.tags goes to cur/
 PASS   Insert message with custom new.tags actually gets the tags
 PASS   Insert message with maildir synced tags goes to cur/
 PASS   Insert message with maildir sync off goes to new/
 PASS   Insert message into folder
 PASS   Insert message into top level folder
 PASS   Insert message into folder with trailing /
 PASS   Insert message into folder, add/remove tags
 PASS   Insert message into non-existent folder
 PASS   Insert message, create folder
 PASS   Insert message, create subfolder
 PASS   Created subfolder should have permissions 0700
 PASS   Created subfolder new/ should also have permissions 0700
 PASS   Insert message, create world-readable subfolder
 PASS   Created world-readable subfolder should have permissions 0755
 PASS   Created world-readable subfolder new/ should also have permissions 0755
 PASS   Insert message, create existing subfolder
 PASS   Insert message, create invalid subfolder
 PASS   Empty tags in new.tags are ignored
 PASS   leading/trailing whitespace in new.tags is ignored
 PASS   Tags starting with '-' in new.tags are forbidden
 PASS   Invalid tags set exit code
In file included from /nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/time.h:25,
                 from /build/notmuch-0.39/lib/notmuch.h:44,
                 from shim-FILE_NOT_EMAIL.c:1:
/nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/features.h:422:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
In file included from /nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/time.h:25,
                 from /build/notmuch-0.39/lib/notmuch.h:44,
                 from shim-READ_ONLY_DATABASE.c:1:
/nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/features.h:422:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
In file included from /nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/time.h:25,
                 from /build/notmuch-0.39/lib/notmuch.h:44,
                 from shim-UPGRADE_REQUIRED.c:1:
/nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/features.h:422:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
In file included from /nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/time.h:25,
                 from /build/notmuch-0.39/lib/notmuch.h:44,
                 from shim-PATH_ERROR.c:1:
/nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/features.h:422:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
In file included from /nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/time.h:25,
                 from /build/notmuch-0.39/lib/notmuch.h:44,
                 from shim-OUT_OF_MEMORY.c:1:
/nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/features.h:422:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
In file included from /nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/time.h:25,
                 from /build/notmuch-0.39/lib/notmuch.h:44,
                 from shim-XAPIAN_EXCEPTION.c:1:
/nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/features.h:422:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
 PASS   EXIT_FAILURE when index_file returns FILE_NOT_EMAIL
 PASS   success exit with --keep when index_file returns FILE_NOT_EMAIL
 PASS   EXIT_FAILURE when index_file returns READ_ONLY_DATABASE
 PASS   success exit with --keep when index_file returns READ_ONLY_DATABASE
 PASS   EXIT_FAILURE when index_file returns UPGRADE_REQUIRED
 PASS   success exit with --keep when index_file returns UPGRADE_REQUIRED
 PASS   EXIT_FAILURE when index_file returns PATH_ERROR
 PASS   success exit with --keep when index_file returns PATH_ERROR
 PASS   EX_TEMPFAIL when index_file returns OUT_OF_MEMORY
 PASS   success exit with --keep when index_file returns OUT_OF_MEMORY
 PASS   EX_TEMPFAIL when index_file returns XAPIAN_EXCEPTION
 PASS   success exit with --keep when index_file returns XAPIAN_EXCEPTION
 PASS   insert converts mboxes on delivery

T080-search: Testing "notmuch search" in several variations
 PASS   Search body
 PASS   Search by from:
 PASS   Search by to:
 PASS   Search by subject:
 PASS   Search by subject (utf-8):
 PASS   Search by id:
 BROKEN Message-Id with spaces
	--- T080-search.7.expected	2025-04-16 21:45:44.864577902 +0000
	+++ T080-search.7.output	2025-04-16 21:45:44.864577902 +0000
	@@ -1 +1 @@
	-messageid@example.com
	+
 PASS   Search by mid:
 PASS   Search by tag:
 PASS   Search by thread:
 PASS   Search body (phrase)
 PASS   Search by from: (address)
 PASS   Search by from: (name)
 PASS   Search by from: (name and address)
 PASS   Search by from: without prefix (name and address)
 PASS   Search by to: (address)
 PASS   Search by to: (name)
 PASS   Search by to: (name and address)
 PASS   Search by to: without prefix (name and address)
 PASS   Search by subject: (phrase)
 PASS   Search for all messages ("*")
 PASS   Search body (utf-8):
 PASS   headers do not have adjacent term positions
 PASS   parts have non-overlapping term positions
 PASS   parts do not have adjacent term positions

T081-sexpr-search: Testing "notmuch search" in several variations
 PASS   all messages: ()
 PASS   all messages: (not)
 PASS   all messages: (and)
 PASS   all messages: (or ())
 PASS   all messages: (or (not))
 PASS   all messages: (or (and))
 PASS   all messages: (or (and) (or) (not (and)))
 PASS   no messages: (or)
 PASS   no messages: (not ())
 PASS   no messages: (not (not))
 PASS   no messages: (not (and))
 PASS   no messages: (not (or (and) (or) (not (and))))
 PASS   and of exact terms
 PASS   and of stemmed terms
 PASS   or of exact terms
 PASS   or of exact terms via field processor
 PASS   single term in body
 PASS   single term in body (case insensitive)
 PASS   single term in body, stemmed version
 PASS   single term in body, unstemmed version
 PASS   Search by 'subject'
 PASS   Search by 'subject' (case insensitive)
 PASS   Search by 'subject' (utf-8):
 PASS   Search by 'subject' (utf-8, and):
 PASS   Search by 'subject' (utf-8, and outside):
 PASS   Search by 'subject' (utf-8, or):
 PASS   Search by 'subject' (utf-8, or outside):
 PASS   Search by 'attachment'
 PASS   Search by 'body'
 PASS   Search by 'body' (phrase)
 PASS   Search by 'body' (utf-8):
 PASS   search without body: prefix
 PASS   negated body: prefix
 PASS   search unprefixed for prefixed term
 PASS   search with body: prefix for term only in subject
 PASS   Search by 'from'
 PASS   Search by 'from' (address)
 PASS   Search by 'from' (name)
 PASS   Search by 'from' (name and address)
 PASS   Search by 'folder' (multiple)
 PASS   Search by 'folder': top level.
 PASS   Search by 'folder' with --output=files
 PASS   Search by 'folder' with --output=files (trailing /)
 PASS   Search by 'folder' (multiple)
 PASS   Search by 'folder' (multiple, trailing /)
 PASS   Search by 'path' with --output=files
 PASS   Search by 'path' with --output=files (trailing /)
 PASS   Search by 'path' specification (multiple)
 PASS   Search by 'path' specification (multiple, trailing /)
 PASS   Search by 'id'
 PASS   Search by 'id' (or)
 PASS   Search by 'is' (multiple)
 PASS   Search by 'mid'
 PASS   Search by 'mid' (or)
 PASS   Search by 'mimetype'
 PASS   ill-formed named query search
 PASS   ill-formed named query search 2
 PASS   search named query
 PASS   Search by 'subject' (utf-8, phrase-token):
 PASS   search named query with other terms
 PASS   search nested named query
 PASS   Search by 'subject' (utf-8, quoted string):
 PASS   Search by 'subject' (combine phrase, term):
 PASS   Search by 'subject' (combine phrase, term 2):
 PASS   Search by 'subject' (combine phrase, term 3):
 PASS   Search by 'tag'
 PASS   Search by 'tag' (multiple)
 PASS   Search by 'tag' and 'subject'
 PASS   Search by 'thread'
 PASS   Search by 'to'
 PASS   Search by 'to' (address)
 PASS   Search by 'to' (name)
 PASS   Search by 'to' (name and address)
 PASS   starts-with, no prefix
 PASS   starts-with, case-insensitive
 PASS   starts-with, no prefix, all messages
 PASS   starts-with, attachment
 PASS   starts-with, folder
 PASS   starts-with, from
 PASS   starts-with, id
 PASS   starts-with, is
 PASS   starts-with, mid
 PASS   starts-with, mimetype
 PASS   starts-with, property
 PASS   starts-with, subject
 PASS   starts-with, tag
 PASS   negated starts-with, tag
 PASS   negated starts-with, tag 2
 PASS   negated starts-with, tag 3
 PASS   starts-with, thread
 PASS   starts-with, to
 PASS   wildcard search for 'is'
 PASS   negated wildcard search for 'is'
 PASS   wildcard search for 'property'
 PASS   wildcard search for 'tag'
 PASS   negated wildcard search for 'tag'
 PASS   search for 'tag' "*"
 PASS   search for missing / empty to
 PASS   Unbalanced parens
 PASS   Unbalanced parens, error message
 PASS   unknown prefix
 PASS   list as prefix
 PASS   illegal nesting
 PASS   starts-with, no argument
 PASS   starts-with, list argument
 PASS   starts-with, too many arguments
 PASS   starts-with, illegal field
 PASS   wildcard, illegal field
 PASS   Search, exclude "deleted" messages from search
 PASS   Search, exclude "deleted" messages from message search --exclude=false
 PASS   Search, exclude "deleted" messages from search, overridden
 PASS   Search, exclude "deleted" messages from threads
 PASS   Search, don't exclude "deleted" messages when --exclude=flag specified
 PASS   Search, don't exclude "deleted" messages from search if not configured
 PASS   regex at top level
 PASS   regex in illegal field
 PASS   regexp 'from' search
 PASS   regexp search for 'from' 2
 PASS   regexp 'folder' search
 PASS   regexp 'id' search
 PASS   unanchored 'is' search
 PASS   anchored 'is' search
 PASS   combine regexp mid and subject
 PASS   regexp 'path' search
 PASS   regexp 'property' search
 PASS   regexp 'property' search via field processor
 PASS   anchored 'tag' search
 PASS   regexp 'thread' search
 PASS   Basic query that matches no messages
 PASS   Same query against threads
 PASS   Mix thread and non-threads query
 PASS   Compound subquery
 PASS   Compound subquery via field processor
 PASS   empty subquery
 PASS   illegal expansion
 PASS   (folder (of subquery))
 PASS   infix query
 PASS   bad infix query 1
 PASS   bad infix query 2
 PASS   bad infix query 3: bad nesting
 PASS   infix query that matches no messages
 PASS   compound infix query
 PASS   compound infix query 2
 PASS   date query, empty
 PASS   date query, one argument
 PASS   date query, two arguments
 PASS   date query, lower bound only
 PASS   date query, upper bound only
 PASS   date query, lower bound only, using *
 PASS   date query, upper bound only, using *
 PASS   date query, illegal nesting 1
 PASS   date query, illegal nesting 2
 PASS   date query, illegal nesting 3
 PASS   date query, illegal nesting 4
 PASS   date query, too many arguments
 PASS   date query, bad date
 PASS   lastmod query, empty
 PASS   lastmod query, one argument
 PASS   lastmod query, one argument (negative)
 PASS   lastmod query, two arguments
 PASS   lastmod query, two arguments, first negative
 PASS   lastmod query, two arguments, second negative
 PASS   lastmod query, lower bound only
 PASS   lastmod query, lower bound only (negative)
 PASS   lastmod query, upper bound only
 PASS   lastmod query, upper bound only (negative)
 PASS   lastmod query, lower bound only, using *
 PASS   lastmod query, upper bound only, using *
 PASS   lastmod query, illegal nesting 1
 PASS   lastmod query, bad from revision
 PASS   lastmod query, bad to revision
 PASS   lastmod query, illegal nesting 2
 PASS   lastmod query, illegal nesting 3
 PASS   lastmod query, illegal nesting 4
 PASS   lastmod query, too many arguments
 PASS   user header (unknown header)
 PASS   adding user header
 PASS   reindexing
 PASS   wildcard search for user header
 PASS   wildcard search for user header via field processor
 PASS   wildcard search for user header 2
 PASS   search for user header
 PASS   search for user header (list token)
 PASS   search for user header (quoted string)
 PASS   search for user header (atoms)
 PASS   check saved query name
 PASS   roundtrip saved query (database)
 PASS   roundtrip saved query
 PASS   unknown saved query
 PASS   syntax error in saved query
 PASS   Saved Search by 'tag' and 'subject'
 PASS   Saved Search: illegal nesting
 PASS   Saved Search: list as prefix
 PASS   Saved Search: bad parameter syntax
 PASS   Saved Search: bad parameter syntax 2
 PASS   Saved Search: bad parameter syntax 3
 PASS   Saved Search: bad parameter syntax 4
 PASS   Saved Search: bad parameter syntax 5
 PASS   Saved Search: bad parameter syntax 6
 PASS   Saved Search: bad parameter syntax 7
 PASS   Saved Search: macro without body
 PASS   macro in query
 PASS   zero argument macro
 PASS   undefined argument
 PASS   Single argument macro
 PASS   Single argument macro, list argument
 PASS   two argument macro
 PASS   macro in regex
 PASS   macro in wildcard
 PASS   nested macros (shadowing)
 PASS   nested macros (no dynamic scope)
 PASS   nested macros (shadowing, regex)
 PASS   nested macros (shadowing, wildcard)
 PASS   combine macro and user defined header
 PASS   combine macro and user defined header

T090-search-output: Testing various settings for "notmuch search --output="
 PASS   --output=threads
 PASS   --output=threads --format=json
 PASS   --output=messages
 PASS   --output=messages --duplicate=1
 PASS   --output=messages --duplicate=2
 PASS   --output=messages --duplicate=3
 PASS   --output=messages --format=json
 PASS   --output=messages --format=json --duplicate=1
 PASS   --output=messages --format=json --duplicate=2
 PASS   --output=messages --format=json --duplicate=3
 PASS   --output=files
 PASS   --output=files --duplicate=1
 PASS   --output=files --format=json
 PASS   --output=files --format=json --duplicate=2
 PASS   --output=tags
 PASS   --output=tags --format=json
 PASS   sanitize output for quoted-printable line-breaks in author and subject
 PASS   search for non-existent message prints nothing
 PASS   search --format=json for non-existent message prints proper empty json

T095-address: Testing "notmuch address" in several variants
 PASS   --output=sender
 PASS   without --output
 PASS   --output=sender --format=json
 PASS   --output=recipients
 PASS   --output=sender --output=recipients
 PASS   --output=sender --output=count
 PASS   --output=recipients --output=address
 PASS   --output=sender --output=address --output=count
 PASS   --output=count --format=json
 PASS   --deduplicate=no --sort=oldest-first --output=sender
 PASS   --deduplicate=no --sort=newest-first --output=sender --output=recipients
 PASS   --deduplicate=address --output=sender --output=recipients
 PASS   --deduplicate=no --output=sender
 PASS   --deduplicate=mailbox --output=sender --output=count
 PASS   --deduplicate=address --output=sender --output=count
 PASS   sexpr query: all messages

T100-search-by-folder: Testing "notmuch search" by folder: and path: (with variations)
 PASS   Single-world folder: specification (multiple results)
 PASS   search by path: specification (multiple)
 PASS   Top level folder
 PASS   Two-word path to narrow results to one
 PASS   Folder search with --output=files
 PASS   Folder search with --output=files (trailing /)
 PASS   After removing duplicate instance of matching path
 PASS   Folder search with --output=files part #2
 PASS   After removing duplicate instance of matching path part #2
 PASS   After rename, old path returns nothing
 PASS   After rename, new path returns result
 PASS   folder: search
 PASS   top level folder: search
 PASS   path: search
 PASS   path: search (trailing /)
 PASS   top level path: search
 PASS   recursive path: search

T110-search-position-overlap-bug: Testing that notmuch does not overlap term positions
 PASS   Search for a@b.c matches
 PASS   Search for x@y.z matches
 PASS   Search for a@y.c must not match

T120-search-insufficient-from-quoting: Testing messages with unquoted . in name
 PASS   Search by first name
 PASS   Search by last name:
 PASS   Search by address:
 PASS   Search for all messages:

T130-search-limiting: Testing "notmuch search" --offset and --limit parameters
 PASS   messages: limit does the right thing
 PASS   messages: concatenation of limited searches
 PASS   messages: limit larger than result set
 PASS   messages: limit = 0
 PASS   messages: offset does the right thing
 PASS   messages: offset = 0
 PASS   messages: negative offset
 PASS   messages: negative offset
 PASS   messages: negative offset combined with limit
 PASS   messages: negative offset combined with equal limit
 PASS   messages: negative offset combined with large limit
 PASS   messages: negative offset larger then results
 PASS   threads: limit does the right thing
 PASS   threads: concatenation of limited searches
 PASS   threads: limit larger than result set
 PASS   threads: limit = 0
 PASS   threads: offset does the right thing
 PASS   threads: offset = 0
 PASS   threads: negative offset
 PASS   threads: negative offset
 PASS   threads: negative offset combined with limit
 PASS   threads: negative offset combined with equal limit
 PASS   threads: negative offset combined with large limit
 PASS   threads: negative offset larger then results

T131-show-limiting: Testing "notmuch show" --offset and --limit parameters
 PASS   messages: limit does the right thing
 PASS   messages: concatenation of limited shows
 PASS   messages: limit larger than result set
 PASS   messages: limit = 0
 PASS   messages: offset does the right thing
 PASS   messages: offset = 0
 PASS   messages: negative offset
 PASS   messages: negative offset
 PASS   messages: negative offset combined with limit
 PASS   messages: negative offset combined with equal limit
 PASS   messages: negative offset combined with large limit
 PASS   messages: negative offset larger than results
 PASS   threads: limit does the right thing
 PASS   threads: concatenation of limited shows
 PASS   threads: limit larger than result set
 PASS   threads: limit = 0
 PASS   threads: offset does the right thing
 PASS   threads: offset = 0
 PASS   threads: negative offset
 PASS   threads: negative offset
 PASS   threads: negative offset combined with limit
 PASS   threads: negative offset combined with equal limit
 PASS   threads: negative offset combined with large limit
 PASS   threads: negative offset larger than results

T140-excludes: Testing "notmuch search, count and show" with excludes in several variations
 PASS   Search, exclude "deleted" messages from search
 PASS   Search, exclude "deleted" messages; alternate config file
 PASS   Search, exclude "deleted" messages from message search
 PASS   Search, exclude "deleted" messages from message search --exclude=false
 PASS   Search, exclude "deleted" messages from message search (non-existent exclude-tag)
 PASS   Search, exclude "deleted" messages from search, overridden
 PASS   Search, exclude "deleted" messages from threads
 PASS   Search, don't exclude "deleted" messages when --exclude=flag specified
 PASS   Search, don't exclude "deleted" messages from search if not configured
 PASS   Search, default exclusion (thread summary)
 PASS   Search, default exclusion (messages)
 PASS   Search, exclude=true (thread summary)
 PASS   Search, exclude=true (messages)
 PASS   Search, exclude=false (thread summary)
 PASS   Search, exclude=false (messages)
 PASS   Search, exclude=flag (thread summary)
 PASS   Search, exclude=flag (messages)
 PASS   Search, exclude=all (thread summary)
 PASS   Search, exclude=all (messages)
 PASS   Search, default exclusion: tag in query (thread summary)
 PASS   Search, default exclusion: tag in query (messages)
 PASS   Search, exclude=true: tag in query (thread summary)
 PASS   Search, exclude=true: tag in query (messages)
 PASS   Search, exclude=false: tag in query (thread summary)
 PASS   Search, exclude=false: tag in query (messages)
 PASS   Search, exclude=flag: tag in query (thread summary)
 PASS   Search, exclude=flag: tag in query (messages)
 PASS   Search, exclude=all: tag in query (thread summary)
 PASS   Search, exclude=all: tag in query (messages)
 PASS   Count, default exclusion (messages)
 PASS   Count, default exclusion (threads)
 PASS   Count, exclude=true (messages)
 PASS   Count, exclude=true (threads)
 PASS   Count, exclude=false (messages)
 PASS   Count, exclude=false (threads)
 PASS   Count, default exclusion: tag in query (messages)
 PASS   Count, default exclusion: tag in query (threads)
 PASS   Count, default exclusion, batch
 PASS   Count, exclude=true: tag in query (messages)
 PASS   Count, exclude=true: tag in query (threads)
 PASS   Count, exclude=false: tag in query (messages)
 PASS   Count, exclude=false: tag in query (threads)
 PASS   Show, default exclusion
 PASS   Show, default exclusion (entire-thread)
 PASS   Show, exclude=true
 PASS   Show, exclude=true (entire-thread)
 PASS   Show, exclude=false
 PASS   Show, exclude=false (entire-thread)

T150-tagging: Testing "notmuch tag"
 PASS   Adding tags
 PASS   Removing tags
 PASS   No tag operations
 PASS   No query
 PASS   Redundant tagging
 PASS   Remove all
 PASS   Remove all with batch
 PASS   Remove all with a no-op
 PASS   Special characters in tags
 PASS   Tagging order
 PASS   --batch
 PASS   --input
 PASS   --batch --input
 PASS   --batch --input --remove-all
 PASS   --batch, dependence on previous line
 PASS   --batch, blank lines and comments
 PASS   --batch: checking error messages
 PASS   --batch: tags with quotes
 PASS   --batch: tags with punctuation and space
 PASS   --batch: unicode tags
 PASS   --batch: only space and % needs to be encoded.
 PASS   --batch: unicode message-ids
 PASS   Empty tag names
 PASS   Tag name beginning with -
 PASS   Xapian exception: read only files
 PASS   sexpr query: (and "wonderful" "wizard")
 PASS   sexpr query: (or "php" "wizard")
 PASS   sexpr query: wizard
 PASS   sexpr query: Wizard
 PASS   sexpr query: (attachment notmuch-help.patch)
 PASS   sexpr query: (mimetype text/html)
 PASS   --batch --query=sexp

T160-json: Testing --format=json output
 PASS   Show message: json
 PASS   Show message: json --body=true
 PASS   Show message: json --body=false
 PASS   Search message: json
 PASS   Show message: json, utf-8
 PASS   Show message: json, inline attachment filename
 PASS   Search message: json, utf-8
 PASS   Search message: json, 64-bit timestamp
 PASS   Format version: too low
 PASS   Format version: too high
 PASS   Show message: multiple filenames
 PASS   Show message: multiple filenames, format version 2
 PASS   show extra headers

T170-sexp: Testing --format=sexp output
 PASS   Show message: sexp
 PASS   Show message: sexp --body=true
 PASS   Show message: sexp --body=false
 PASS   Search message: sexp
 PASS   Show message: sexp, utf-8
 PASS   Search message: sexp, utf-8
 PASS   Show message: sexp, inline attachment filename
 PASS   show extra headers

T180-text: Testing --format=text output
 PASS   Show message: text
 PASS   Search message: text
 PASS   Show message: text, utf-8
 PASS   Search message: text, utf-8
 PASS   Search message tags: text0
 PASS   Compare text vs. text0 for threads
 PASS   Compare text vs. text0 for messages
 PASS   Compare text vs. text0 for files
 PASS   Compare text vs. text0 for tags

T190-multipart: Testing output of multipart message
 PASS   --format=text --part=0, full message
 PASS   --format=text --part=0 --body=false, message header
 PASS   --format=text --part=1, message body
 PASS   --format=text --part=2, multipart/mixed
 PASS   --format=text --part=3, rfc822 part
 PASS   --format=text --part=4, rfc822's multipart
 PASS   --format=text --part=5, rfc822's html part
 PASS   --format=text --include-html --part=5, rfc822's html part
 PASS   --format=text --part=6, rfc822's text part
 PASS   --format=text --part=7, inline attachment
 PASS   --format=text --part=8, plain text part
 PASS   --format=text --part=9, pgp signature (unverified)
 PASS   --format=text --part=8, no part, expect error
 PASS   --format=json --part=0, full message
 PASS   --format=json --part=1, message body
 PASS   --format=json --part=2, multipart/mixed
 PASS   --format=json --part=3, rfc822 part
 PASS   --format=json --part=4, rfc822's multipart/alternative
 PASS   --format=json --part=5, rfc822's html part
 PASS   --format=json --part=6, rfc822's text part
 PASS   --format=json --part=7, inline attachment
 PASS   --format=json --part=8, plain text part
 PASS   --format=json --part=9, pgp signature (unverified)
 PASS   --format=json --part=10, no part, expect error
 PASS   --format=raw
 PASS   --format=raw --part=0, full message
 PASS   --format=raw --part=1, message body
 PASS   --format=raw --part=2, multipart/mixed
 PASS   --format=raw --part=3, rfc822 part
 PASS   --format=raw --part=4, rfc822's multipart
 PASS   --format=raw --part=5, rfc822's html part
 PASS   --format=raw --part=6, rfc822's text part
 PASS   --format=raw --part=7, inline attachment
 PASS   --format=raw --part=8, plain text part
 PASS   --format=raw --part=9, pgp signature (unverified)
 PASS   --format=raw --part=10, no part, expect error
 PASS   --format=mbox
 PASS   --format=mbox --part=1, incompatible, expect error
 PASS   'notmuch reply' to a multipart message
 PASS   'notmuch reply' to a multipart message with json format
 PASS   'notmuch show --part' does not corrupt a part with CRLF pair
 PASS   html parts excluded by default
 PASS   html parts included
 PASS   indexes mime-type #1
 PASS   indexes mime-type #2
 PASS   indexes mime-type #3
 PASS   case of Content-Disposition doesn't matter for indexing

T200-thread-naming: Testing naming of threads with changing subject
 PASS   Initial thread name (oldest-first search)
 PASS   Initial thread name (newest-first search)
 PASS   Changed thread name (oldest-first search)
 PASS   Changed thread name (newest-first search)
 PASS   Ignore added reply prefix (Re:)
 PASS   Ignore added reply prefix (Aw:)
 PASS   Ignore added reply prefix (Vs:)
 PASS   Ignore added reply prefix (Sv:)
 PASS   Use empty subjects if necessary.
 PASS   Avoid empty subjects if possible (newest-first).
 PASS   Avoid empty subjects if possible (oldest-first).
 PASS   Test order of messages in "notmuch show"

T205-author-naming: Testing naming of authors with unusual addresses
 PASS   Add author with empty quoted real name

T206-author-separator: Testing custom separator for authors
 PASS   Adding parent message
 PASS   Adding initial child message
 PASS   Adding second child message
 PASS   Custom separarator is used

T210-raw: Testing notmuch show --format=raw
 PASS   Attempt to show multiple raw messages
 PASS   Show a raw message
 PASS   Show another raw message
 PASS   content, message of size 0001024
 PASS   return value, message of size 0001024
 PASS   content, message of size 0002048
 PASS   return value, message of size 0002048
 PASS   content, message of size 0004096
 PASS   return value, message of size 0004096
 PASS   content, message of size 0008192
 PASS   return value, message of size 0008192
 PASS   content, message of size 0016384
 PASS   return value, message of size 0016384
 PASS   content, message of size 0032768
 PASS   return value, message of size 0032768
 PASS   content, message of size 0065536
 PASS   return value, message of size 0065536
 PASS   content, message of size 0131072
 PASS   return value, message of size 0131072
 PASS   content, message of size 0262144
 PASS   return value, message of size 0262144
 PASS   content, message of size 0524288
 PASS   return value, message of size 0524288
 PASS   content, message of size 1048576
 PASS   return value, message of size 1048576
 PASS   raw content, duplicate files

T220-reply: Testing "notmuch reply" in several variations
 PASS   Basic reply
 PASS   Basic reply (query=sexp)
 PASS   Multiple recipients
 PASS   Reply with CC
 PASS   Reply from alternate address
 PASS   Reply from address in named group list
 PASS   Support for Reply-To
 PASS   Un-munging Reply-To
 PASS   Un-munging Reply-To With Exact Match
 PASS   Un-munging Reply-To With Raw addr-spec
 PASS   Message with header of exactly 200 bytes
 PASS   From guessing: Envelope-To
 PASS   From guessing: X-Original-To
 PASS   From guessing: Delivered-To
 PASS   From guessing: multiple Delivered-To
 PASS   Reply with RFC 2047-encoded headers
 PASS   Reply with RFC 2047-encoded headers (JSON)
 PASS   Reply to a message with multiple Cc headers
 PASS   format json, --duplicate=2, duplicate key
 PASS   format json, subject, --duplicate=1
 PASS   format json, subject, --duplicate=2
 PASS   format json, body, --duplicate=1
 PASS   format json, body, --duplicate=2
 PASS   format json, --duplicate=1, 'duplicate' key
 PASS   format json, --duplicate=2, 'duplicate' key
 PASS   format json, --duplicate=3, 'duplicate' key
 PASS   format json, --duplicate=4, 'duplicate' key
 PASS   format json, --duplicate=5, 'duplicate' key

T230-reply-to-sender: Testing "notmuch reply --reply-to=sender" in several variations
 PASS   Basic reply-to-sender
 PASS   From Us, Basic reply to message
 PASS   Multiple recipients
 PASS   From Us, Multiple TO recipients
 PASS   Reply with CC
 PASS   From Us, Reply with CC
 PASS   From Us, Reply no TO but with CC
 PASS   Reply from alternate address
 PASS   Support for Reply-To
 PASS   Support for Reply-To with multiple recipients
 PASS   Un-munging Reply-To
 PASS   Message with header of exactly 200 bytes

T240-dump-restore: Testing "notmuch dump" and "notmuch restore"
 PASS   dump header
 PASS   Dumping all tags
 PASS   Dumping all tags II
 PASS   Clearing all tags
 PASS   Clearing all tags
 PASS   Restoring original tags
 PASS   Restore with nothing to do
 PASS   Accumulate with existing tags
 PASS   Accumulate with no tags
 PASS   Accumulate with new tags
 PASS   Invalid restore invocation
 PASS   dump --output=outfile
 PASS   dump --output=outfile --
 PASS   dump --gzip
 PASS   dump --gzip --output=outfile
 PASS   restoring gzipped stdin
 PASS   restoring gzipped file
 PASS   dump -- from:cworth
 PASS   dump --query=sexp -- '(from cworth)'
 PASS   dump --query=sexp --output=outfile '(from cworth)'
 PASS   dump --output=outfile from:cworth
 PASS   dump --output=outfile -- from:cworth
 PASS   Check for a safe set of message-ids
 PASS   format=batch-tag, dump sanity check.
 PASS   format=batch-tag, missing newline
 PASS   format=batch-tag, # round-trip
 PASS   format=batch-tag, # blank lines and comments
 PASS   format=batch-tag, # reverse-round-trip empty tag
 PASS   restoring empty file is not an error
 PASS   file of comments and blank lines is not an error
 PASS   detect format=batch-tag with leading comments and blanks
 PASS   detect format=sup with leading comments and blanks
 PASS   format=batch-tag, round trip with strange tags
 PASS   format=batch-tag, checking encoded output
 PASS   restoring sane tags
 PASS   format=batch-tag, restore=auto
 PASS   format=sup, restore=auto
 PASS   format=batch-tag, restore=default
 PASS   format=sup, restore=default
 PASS   restore: checking error messages
 PASS   roundtripping random message-ids and tags

T250-uuencode: Testing handling of uuencoded data
 PASS   Ensure content before uu data is indexed
 PASS   Ensure uu data is not indexed
 PASS   Ensure content after uu data is indexed

T260-thread-order: Testing threading when messages received out of order
 PASS   Messages with one parent get linked in all delivery orders
 PASS   Messages with all parents get linked in all delivery orders

T270-author-order: Testing author reordering;
 PASS   Adding parent message
 PASS   Adding initial child message
 PASS   Adding second child message
 PASS   Searching when all three messages match
 PASS   Searching when two messages match
 PASS   Searching when only one message matches
 PASS   Searching when only first message matches
 PASS   Adding duplicate author
 PASS   Searching when all four messages match
 PASS   Adding non-monotonic child message
 PASS   Searching non-monotonic messages (oldest-first)
 PASS   Searching non-monotonic messages (newest-first)

T280-from-guessing: Testing From line heuristics (with multiple configured addresses)
 PASS   Magic from guessing (nothing to go on)
 PASS   Magic from guessing (Envelope-to:)
 PASS   Magic from guessing (X-Original-To:)
 PASS   Magic from guessing (Received: .. for ..)
 PASS   Magic from guessing (Received: domain)
 PASS   Magic from guessing (multiple Received: headers)
 PASS   Testing From line heuristics (with single configured address)
 PASS   Magic from guessing (nothing to go on)
 PASS   Magic from guessing (Envelope-to:)
 PASS   Magic from guessing (X-Original-To:)
 PASS   Magic from guessing (Received: .. for ..)
 PASS   Magic from guessing (Received: domain)

T290-long-id: Testing messages with ridiculously-long message IDs
 PASS   Referencing long ID before adding
 PASS   Adding message with long ID
 PASS   Referencing long ID after adding
 PASS   Ensure all messages were threaded together

T300-encoding: Testing encoding issues
 PASS   Message with text of unknown charset
 PASS   Search for ISO-8859-2 encoded message
 PASS   RFC 2047 encoded word with spaces
 PASS   RFC 2047 encoded words back to back
 PASS   RFC 2047 encoded words without space before or after
 PASS   Mislabeled Windows-1252 encoding

T310-emacs: Testing emacs interface
 PASS   Syntax of emacs test library
 PASS   Basic notmuch-hello view in emacs
 PASS   Saved search with 0 results
 PASS   No saved searches displayed (all with 0 results)
 PASS   Basic notmuch-search view in emacs
 PASS   Functions in search-result-format
 PASS   Incremental parsing of search results
 PASS   Navigation of notmuch-hello to search results
 PASS   Basic notmuch-show view in emacs
 PASS   Basic notmuch-show view in emacs default indentation
 PASS   Basic notmuch-show view in emacs without indentation
 PASS   Basic notmuch-show view in emacs with fourfold indentation
 PASS   notmuch-show for message with invalid From
 PASS   Navigation of notmuch-search to thread view
 PASS   Message with .. in Message-Id:
 PASS   Message with quote in Message-Id:
 PASS   Sending a message via (fake) SMTP
 PASS   Folding a long header when sending via (fake) SMTP
 PASS   Verify that sent messages are saved/searchable (via FCC)
 PASS   notmuch-fcc-dirs set to nil
 PASS   notmuch-fcc-dirs set to a string
 PASS   notmuch-fcc-dirs set to a list (with match)
 PASS   notmuch-fcc-dirs set to a list (catch-all)
 PASS   notmuch-fcc-dirs set to a list (no match)
 PASS   Reply within emacs
 PASS   Reply within emacs to a message with TAB in subject
 PASS   Reply from alternate address within emacs
 PASS   Reply with show.extra_headers set
 PASS   Reply from address in named group list within emacs
 PASS   Reply within emacs to a multipart/mixed message
 PASS   Reply within emacs to a multipart/alternative message
 PASS   Reply within emacs to an html-only message
 PASS   Reply within emacs to message from self
 PASS   Quote MML tags in reply
 PASS   Save attachment from within emacs using notmuch-show-save-attachments
 PASS   Save attachment from within emacs using notmuch-show-save-part
 PASS   Save 8bit attachment from within emacs using notmuch-show-save-attachments
 PASS   View raw message within emacs
 PASS   Hiding/showing signature in notmuch-show view
 PASS   Detection and hiding of top-post quoting of message
 PASS   Hiding message in notmuch-show view
 PASS   Hiding message with visible citation in notmuch-show view
 PASS   notmuch-show: show message headers
 PASS   notmuch-show: hide message headers
 PASS   notmuch-show: hide message headers (w/ notmuch-show-toggle-visibility-headers)
 PASS   notmuch-show: collapse all messages in thread
 PASS   notmuch-show: uncollapse all messages in thread
 PASS   Stashing in notmuch-show
 PASS   Stashing in notmuch-search
 PASS   notmuch-show-advance-and-archive with invisible signature
 PASS   Refresh show buffer
 PASS   Refresh modified show buffer
 PASS   Do not call notmuch for non-inlinable application/mpeg parts
 PASS   Do not call notmuch for non-inlinable audio/mpeg parts
 PASS   notmuch-hello-mode hook is called
 PASS   notmuch-hello-mode hook is not called on updates
 PASS   notmuch-hello-refresh hook is called
 PASS   notmuch-hello-refresh hook is called on updates
 PASS   Rendering HTML mail with images
 PASS   Search handles subprocess error exit codes
 PASS   Search handles subprocess warnings
 PASS   Term escaping
 PASS   Sending a message calls the send message hooks
 PASS   notmuch-search with nonexistent CWD

T312-emacs-hl-line: Testing emacs hl-line-mode
 PASS   line 1, search
 PASS   line 1, tree
 PASS   line 1, unthreaded
 PASS   line 1, search, refresh
 PASS   line 1, tree, refresh
 PASS   line 1, unthreaded, refresh
 PASS   line 12, notmuch-search
 PASS   line 12, tree
 PASS   line 12, unthreaded
 PASS   line 12, search, refresh
 PASS   line 12, tree, refresh
 PASS   line 12, unthreaded, refresh
 PASS   hl-line disabled, search
 PASS   hl-line disabled, tree
 PASS   hl-line disabled, unthreaded

T315-emacs-tagging: Testing emacs interface
 PASS   Add tag from search view
 PASS   Remove tag from search view
 PASS   Add tag (large query)
 PASS   notmuch-show: add single tag to single message
 PASS   notmuch-show: remove single tag from single message
 PASS   notmuch-show: add multiple tags to single message
 PASS   notmuch-show: remove multiple tags from single message
 PASS   notmuch-show: before-tag-hook is run, variables are defined
 PASS   notmuch-show: after-tag-hook is run, variables are defined
 PASS   Search thread tag operations are race-free
 PASS   Search global tag operations are race-free
 PASS   undo with empty history is an error
 PASS   undo tagging in search mode
 PASS   undo tagging in search mode (multiple operations)
 PASS   undo tagging in search mode (multiple undo)
 PASS   undo tagging in search mode (via binding)
 PASS   undo tagging in show mode
 PASS   undo tagging in show mode (multiple operations)
 PASS   undo tagging in show mode (multiple undo)
 PASS   undo tagging in show mode (via binding)
 PASS   undo tagging in tree mode
 PASS   undo tagging in tree mode (multiple operations)
 PASS   undo tagging in tree mode (multiple undo)
 PASS   undo tagging in tree mode (via binding)
 PASS   undo tagging in unthreaded mode
 PASS   undo tagging in unthreaded mode (multiple operations)
 PASS   undo tagging in unthreaded mode (multiple undo)
 PASS   undo tagging in unthreaded mode (via binding)

T320-emacs-large-search-buffer: Testing Emacs with large search results buffer
 PASS   Ensure that emacs doesn't drop results

T330-emacs-subject-to-filename: Testing emacs: mail subject to filename
 PASS   no patch sequence number
 PASS   patch sequence number #1
 PASS   patch sequence number #2
 PASS   patch sequence number #3
 PASS   patch sequence number #4
 PASS   patch sequence number #5
 PASS   patch sequence number #6
 PASS   patch sequence number #7
 PASS   filename #1
 PASS   filename #2
 PASS   filename #3
 PASS   filename #4
 PASS   filename #5
 PASS   filename #6
 PASS   filename #7
 PASS   filename #8
 PASS   filename #9
 PASS   patch filename #1
 PASS   patch filename #2
 PASS   patch filename #3
 PASS   patch filename #4

T340-maildir-sync: Testing maildir synchronization
 PASS   Adding 'S' flag to existing filename removes 'unread' tag
 PASS   Adding message with 'S' flag prevents 'unread' tag
 PASS   Adding message with 'S' w/o 'unread' in new.tags prevents 'unread' tag
 PASS   Adding 'replied' tag adds 'R' flag to filename
 PASS   notmuch show works with renamed file (without notmuch new)
 PASS   notmuch reply works with renamed file (without notmuch new)
 PASS   notmuch new detects no file rename after tag->flag synchronization
 PASS   When read, message moved from new to cur
 PASS   No rename should be detected by notmuch new
 PASS   Adding non-maildir tags does not move message from new to cur
 PASS   Message in cur lacking maildir info gets one on any tag change
 PASS   Message in new with maildir info is moved to cur on any tag change
 PASS   Removing 'S' flag from existing filename adds 'unread' tag
 PASS   Removing info from filename leaves tags unchanged
 PASS   Can remove unread tag from message in non-maildir directory
 PASS   Message in non-maildir directory does not get renamed
 PASS   notmuch dump/restore re-synchronizes maildir tags with flags
 PASS   Adding flags to duplicate message tags the mail
 PASS   Adding duplicate message without flags does not remove tags
 PASS   Tag changes modify flags of multiple files
 PASS   Synchronizing tag changes preserves unsupported maildir flags
 PASS   A file with non-compliant maildir info will not be renamed
 PASS   Files in new/ get default synchronized tags
 PASS   draft is valid in new.tags
 PASS   flagged is valid in new.tags
 PASS   passed is valid in new.tags
 PASS   replied is valid in new.tags

T351-pgpmime-mangling: Testing PGP/MIME message mangling
 PASS   show 'Mixed-Up' mangled PGP/MIME message correctly
 PASS   reply to 'Mixed-Up' mangled PGP/MIME message correctly
 PASS   repaired 'Mixed-up' messages can be found with index.repaired=mixedup
 PASS   index cleartext of 'Mixed-Up' mangled PGP/MIME message
 PASS   search cleartext of 'Mixed-Up' mangled PGP/MIME message

T355-smime: Testing S/MIME signature verification and decryption
 PASS   emacs delivery of S/MIME signed message
 PASS   emacs delivery of S/MIME encrypted + signed message
 PASS   Signature verification (openssl)
 PASS   signature verification (notmuch CLI)
 PASS   Decryption and signature verification (openssl)
 PASS   Decryption (notmuch CLI)
 PASS   Cryptographic message status (encrypted+signed)
 PASS   encrypted+signed message is known to be encrypted, but signature is unknown
 PASS   Encrypted body is not indexed
 PASS   Reindex cleartext
 PASS   signature is now known
 PASS   Encrypted body is indexed
 PASS   index PKCS#7 SignedData message
 PASS   do not index embedded certificates from PKCS#7 SignedData
 PASS   know the MIME type of the embedded part in PKCS#7 SignedData
 PASS   PKCS#7 SignedData message is tagged 'signed'
 PASS   show contents of PKCS#7 SignedData message
 PASS   reply to PKCS#7 SignedData message with proper quoting and attribution
 PASS   show PKCS#7 SignedData outputs valid JSON
 PASS   Verify signature on PKCS#7 SignedData message
 PASS   Verify signature on PKCS#7 SignedData message signer User ID

T356-protected-headers: Testing Message decryption with protected headers
 PASS   verify protected header is not visible without decryption
 PASS   verify protected header is visible with decryption
 PASS   when no external header is present, show masked subject as null
 PASS   misplaced protected headers should not be made visible during decryption
 PASS   verify double-wrapped phony protected header is not visible when inner decryption fails
 PASS   cleartext phony protected headers should not be made visible when decryption fails
 PASS   wrapped protected headers should not be made visible during decryption
 PASS   internal headers without protected-header attribute should be skipped
 PASS   verify nested message/rfc822 protected header is visible
 PASS   show cryptographic envelope on signed mail
 PASS   verify signed protected header
 PASS   protected subject does not leak by default in replies
 PASS   protected subject is not indexed by default
 PASS   reindex message with protected header
 PASS   protected subject is indexed when cleartext is indexed
 PASS   indexed protected subject is visible in search
 PASS   indexed protected subject is not visible in reply header
 PASS   verify correct protected header when submessage exists
 PASS   verify protected header is both signed and encrypted
 PASS   verify protected header is signed even when not masked
 PASS   reindex everything, ensure headers are as expected
 PASS   when rendering protected headers, avoid rendering legacy-display part
 PASS   when replying, avoid rendering legacy-display part
 PASS   do not treat legacy-display part as body when indexing
 PASS   identify message that had a legacy display part skipped during indexing
 PASS   verify signed PKCS#7 subject (multipart-signed)
 PASS   verify signed PKCS#7 subject (multipart-signed) signer User ID
 PASS   verify signed PKCS#7 subject (onepart-signed)
 PASS   verify signed PKCS#7 subject (onepart-signed) signer User ID
 PASS   confirm signed and encrypted PKCS#7 subject (sign+enc)
 PASS   confirm signed and encrypted PKCS#7 subject (sign+enc) signer User ID
 PASS   confirm signed and encrypted PKCS#7 subject (sign+enc+legacy-disp)
 PASS   confirm signed and encrypted PKCS#7 subject (sign+enc+legacy-disp) signer User ID
 PASS   confirm encryption-protected PKCS#7 subject (enc+legacy-disp)

T358-emacs-protected-headers: Testing protected headers in emacs interface
 PASS   notmuch-search should show not unindexed protected subject header in emacs
 PASS   notmuch-show should not show unindexed protected subject header in emacs when nm-c-process-mime is nil
 PASS   notmuch-show should show protected subject header in emacs
 PASS   Reply within emacs to a message with protected headers, not leaking subject
 PASS   defaulting to indexing cleartext
 PASS   try reindexing protected header message
 PASS   notmuch-search should show indexed protected subject header in emacs
 PASS   don't leak protected subject during reply, even if indexed

T360-symbol-hiding: Testing exception symbol hiding
 PASS   running test
 PASS   checking output
 PASS   comparing existing to exported symbols

T370-search-folder-coherence: Testing folder tags removed and added through file renames remain consistent
 PASS   No new messages
 PASS   Single new message
 PASS   Add second folder for same message
 PASS   Multiple files for same message
 PASS   Test matches folder:spam
 PASS   Remove folder:spam copy of email
 PASS   No mails match the folder:spam search

T380-atomicity: Testing atomicity
 PASS   "notmuch new" is idempotent under arbitrary aborts
 PASS   detected 21>10 abort points

T385-transactions: Testing transactions
In file included from /nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/time.h:25,
                 from /build/notmuch-0.39/lib/notmuch.h:44,
                 from no-close.c:1:
/nix/store/pz6jgrfqyl2il2785a75vmwdp9vypv0j-glibc-2.40-66-dev/include/features.h:422:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
 PASS   initial new
 PASS   Some changes saved with open transaction

T391-python-cffi: Testing python bindings (pytest)

T392-python-cffi-notmuch: Testing python bindings (notmuch test suite)

T395-ruby: Testing ruby bindings
 PASS   compare thread ids
 PASS   compare message ids
 PASS   get non-existent file
 PASS   count messages
 PASS   count threads
 PASS   get all tags
 PASS   omit excluded all
 PASS   check sort argument
 PASS   check exclude_tags argument

T400-hooks: Testing hooks
 PASS   pre-new is run [traditional]
 PASS   post-new is run [traditional]
 PASS   post-insert hook is run [traditional]
 PASS   pre-new is run before post-new [traditional]
 PASS   pre-new non-zero exit status (hook status) [traditional]
 PASS   pre-new non-zero exit status (notmuch status) [traditional]
 PASS   pre-new non-zero exit status aborts new [traditional]
 PASS   post-new non-zero exit status (hook status) [traditional]
 PASS   post-new non-zero exit status (notmuch status) [traditional]
 PASS   post-insert hook does not affect insert status [traditional]
 PASS   hook without executable permissions [traditional]
 PASS   hook execution failure [traditional]
 PASS   post-new with write access [traditional]
 PASS   pre-new with write access [traditional]
 PASS   add message in pre-new [traditional]
 PASS   NOTMUCH_CONFIG is set
 PASS   NOTMUCH_CONFIG is set by --config
 PASS   pre-new is run [profile]
 PASS   post-new is run [profile]
 PASS   post-insert hook is run [profile]
 PASS   pre-new is run before post-new [profile]
 PASS   pre-new non-zero exit status (hook status) [profile]
 PASS   pre-new non-zero exit status (notmuch status) [profile]
 PASS   pre-new non-zero exit status aborts new [profile]
 PASS   post-new non-zero exit status (hook status) [profile]
 PASS   post-new non-zero exit status (notmuch status) [profile]
 PASS   post-insert hook does not affect insert status [profile]
 PASS   hook without executable permissions [profile]
 PASS   hook execution failure [profile]
 PASS   post-new with write access [profile]
 PASS   pre-new with write access [profile]
 PASS   add message in pre-new [profile]
 PASS   NOTMUCH_CONFIG is set
 PASS   NOTMUCH_CONFIG is set by --config
 PASS   pre-new is run [explicit]
 PASS   post-new is run [explicit]
 PASS   post-insert hook is run [explicit]
 PASS   pre-new is run before post-new [explicit]
 PASS   pre-new non-zero exit status (hook status) [explicit]
 PASS   pre-new non-zero exit status (notmuch status) [explicit]
 PASS   pre-new non-zero exit status aborts new [explicit]
 PASS   post-new non-zero exit status (hook status) [explicit]
 PASS   post-new non-zero exit status (notmuch status) [explicit]
 PASS   post-insert hook does not affect insert status [explicit]
 PASS   hook without executable permissions [explicit]
 PASS   hook execution failure [explicit]
 PASS   post-new with write access [explicit]
 PASS   pre-new with write access [explicit]
 PASS   add message in pre-new [explicit]
 PASS   NOTMUCH_CONFIG is set
 PASS   NOTMUCH_CONFIG is set by --config
 PASS   pre-new is run [relative]
 PASS   post-new is run [relative]
 PASS   post-insert hook is run [relative]
 PASS   pre-new is run before post-new [relative]
 PASS   pre-new non-zero exit status (hook status) [relative]
 PASS   pre-new non-zero exit status (notmuch status) [relative]
 PASS   pre-new non-zero exit status aborts new [relative]
 PASS   post-new non-zero exit status (hook status) [relative]
 PASS   post-new non-zero exit status (notmuch status) [relative]
 PASS   post-insert hook does not affect insert status [relative]
 PASS   hook without executable permissions [relative]
 PASS   hook execution failure [relative]
 PASS   post-new with write access [relative]
 PASS   pre-new with write access [relative]
 PASS   add message in pre-new [relative]
 PASS   NOTMUCH_CONFIG is set
 PASS   NOTMUCH_CONFIG is set by --config
 PASS   pre-new is run [XDG]
 PASS   post-new is run [XDG]
 PASS   post-insert hook is run [XDG]
 PASS   pre-new is run before post-new [XDG]
 PASS   pre-new non-zero exit status (hook status) [XDG]
 PASS   pre-new non-zero exit status (notmuch status) [XDG]
 PASS   pre-new non-zero exit status aborts new [XDG]
 PASS   post-new non-zero exit status (hook status) [XDG]
 PASS   post-new non-zero exit status (notmuch status) [XDG]
 PASS   post-insert hook does not affect insert status [XDG]
 PASS   hook without executable permissions [XDG]
 PASS   hook execution failure [XDG]
 PASS   post-new with write access [XDG]
 PASS   pre-new with write access [XDG]
 PASS   add message in pre-new [XDG]
 PASS   NOTMUCH_CONFIG is set
 PASS   NOTMUCH_CONFIG is set by --config
Error: database path '/build/notmuch-0.39/test/tmp.T400-hooks/database.85' does not exist or is not a directory.
 PASS   pre-new is run [split]
 PASS   post-new is run [split]
 PASS   post-insert hook is run [split]
 PASS   pre-new is run before post-new [split]
 PASS   pre-new non-zero exit status (hook status) [split]
 PASS   pre-new non-zero exit status (notmuch status) [split]
 PASS   pre-new non-zero exit status aborts new [split]
 PASS   post-new non-zero exit status (hook status) [split]
 PASS   post-new non-zero exit status (notmuch status) [split]
 PASS   post-insert hook does not affect insert status [split]
 PASS   hook without executable permissions [split]
 PASS   hook execution failure [split]
 PASS   post-new with write access [split]
 PASS   pre-new with write access [split]
 PASS   add message in pre-new [split]
 PASS   NOTMUCH_CONFIG is set
 PASS   NOTMUCH_CONFIG is set by --config

T405-external: Testing hooks
 PASS   'notmuch foo' runs notmuch-foo
 PASS   NOTMUCH_CONFIG is set
 PASS   NOTMUCH_CONFIG is set by --config

T410-argument-parsing: Testing argument parsing
 PASS   sanity check
 PASS   sanity check zero values
 PASS   space instead of = between parameter name and value
 PASS   --boolean=true
 PASS   --boolean=false
 PASS   --no-boolean
 PASS   --no-flag
 PASS   test keyword arguments without value
 PASS   test keyword arguments with non-default value separated by a space
 PASS   test keyword arguments without value at the end
 PASS   test keyword arguments without value but with = (should be an error)

T420-emacs-test-functions: Testing emacs test function sanity
 PASS   emacs test function sanity

T430-emacs-address-cleaning: Testing emacs address cleaning
 PASS   notmuch-test-address-clean part 1
 PASS   notmuch-test-address-clean part 2
 PASS   notmuch-test-address-clean part 3

T440-emacs-hello: Testing emacs notmuch-hello view
 PASS   User-defined section with inbox tag
 PASS   User-defined section with empty, hidden entry
 PASS   User-defined section, unread tag filtered out
 PASS   User-defined section, different query for counts
 PASS   Empty custom tags section
 PASS   Empty custom queries section
 PASS   Column alignment for tag/queries with long names
 PASS   All tags show up

T450-emacs-show: Testing emacs notmuch-show view
 PASS   Hiding Original Message region at beginning of a message
 PASS   Bare subject #1
 PASS   Bare subject #2
 PASS   Bare subject #3
 PASS   don't process cryptographic MIME parts
 PASS   process cryptographic MIME parts
 PASS   process cryptographic MIME parts (w/ notmuch-show-toggle-process-crypto)
 PASS   notmuch-search-show-thread returns non-nil on success
 PASS   notmuch-search-show-thread returns nil when there are no messages
 PASS   notmuch-show: don't elide non-matching messages
 PASS   notmuch-show: elide non-matching messages
 PASS   Hide bodies of messages by depth
 PASS   Hide bodies of messages by height
 PASS   Hide bodies of messages; show only leaves.
 PASS   Hide bodies of messages (depth > 1)
 PASS   Hide bodies of messages by size
 PASS   Hide bodies of messages by size > 450
 PASS   notmuch-show: elide non-matching messages (w/ notmuch-show-toggle-elide-non-matching)
 PASS   notmuch-show: elide non-matching messages (w/ prefix arg to notmuch-show)
 PASS   notmuch-show: disable indentation of thread content (w/ notmuch-show-toggle-thread-indentation)
 PASS   id buttonization
 PASS   Show handles subprocess errors
 PASS   text/enriched exploit mitigation
 PASS   multipart/alternative hides html by default
 PASS   show decrypted message
 PASS   show encrypted rfc822 message
 PASS   show undecryptable message
 PASS   show encrypted message when not processing crypto
 PASS   notmuch-show with nonexistent CWD
 PASS   display of text/calendar
 PASS   display of text/calendar, symlinked tmpdir
 PASS   tar not inlined by default
 PASS   tar not inlined by default on refresh
 PASS   duplicate=3, subject
 PASS   duplicate=3, stash
 PASS   duplicate=0
 PASS   duplicate=1000
 PASS   duplicate=4
 PASS   duplicate=4, raw
 PASS   notmuch-show for message with subject with embedded CRNL

T453-emacs-reply: Testing emacs reply
 PASS   tar not inlined by default
 PASS   body, duplicate=1
 PASS   body, duplicate=2
 PASS   duplicate=3, subject
 PASS   duplicate=4

T454-emacs-dont-reply-names: Testing message-dont-reply-to-names in emacs replies
 PASS   regular expression
 PASS   predicate
 PASS   nil value

T455-emacs-charsets: Testing emacs notmuch-show charset handling
 PASS   Text parts are decoded when rendering
 PASS   8bit text parts are decoded when rendering
 PASS   HTML parts are decoded when rendering
 PASS   Text parts are not decoded when saving
 PASS   8bit text parts are not decoded when saving
 PASS   HTML parts are not decoded when saving
 PASS   Binary parts are not decoded when saving
 PASS   Text message are not decoded when viewing
 PASS   8bit text message are not decoded when viewing

T461-emacs-search-exclude: Testing exclude options persist between Emacs search and tree modes
 PASS   Search doesn't contain excluded mail by default
 PASS   Toggling exclude in search will show excluded mail
 PASS   Tree search doesn't contain excluded mail by default
 PASS   Toggling exclude in tree search will show excluded mail
 PASS   Unthreaded search doesn't contain excluded mail by default
 PASS   Toggling exclude in unthreaded will show excluded mail
 PASS   Value of hide-excluded from search persists into tree search
 PASS   Value of hide-excluded from search persists into unthreaded
 PASS   Value of hide-excluded from tree persists into search
 PASS   Value of hide-excluded from tree persists into unthreaded
 PASS   Value of hide-excluded from unthreaded persists into tree
 PASS   Value of hide-excluded from unthreaded persists into search

T465-emacs-unthreaded: Testing emacs unthreaded interface
 PASS   large thread
 PASS   message from large thread (status)
 PASS   Functions in unthreaded-result-format
 PASS   notmuch-unthreaded with nonexistent CWD
 PASS   duplicate=3, subject
 PASS   duplicate=4

T470-missing-headers: Testing messages with missing headers
 PASS   Search: text
 PASS   Search: json
 PASS   Show: text
 PASS   Show: json

T480-hex-escaping: Testing hex encoding and decoding
 PASS   round trip
 PASS   punctuation
 PASS   round trip newlines
 PASS   round trip 8bit chars
 PASS   round trip (in-place)
 PASS   punctuation (in-place)
 PASS   round trip newlines (in-place)
 PASS   round trip 8bit chars (in-place)

T490-parse-time-string: Testing date/time parser module
 PASS   date(1) default format without TZ code
 PASS   date(1) --rfc-2822 format
 PASS   date(1) --rfc=3339=seconds format
 PASS   Date parser tests
 PASS   Second rounding tests

T500-search-date: Testing date:since..until queries
 PASS   Absolute date range
 PASS   Absolute date range with 'same' operator
 PASS   Absolute date field
 PASS   Absolute time range with TZ

T510-thread-replies: Testing test of proper handling of in-reply-to and references headers
 PASS   Use References when In-Reply-To is broken
 PASS   Prefer References to dodgy In-Reply-To
 PASS   Use In-Reply-To when no References
 PASS   Use last Reference when In-Reply-To is dodgy
 PASS   Ignore garbage at the end of References
 PASS   reply to ghost
 PASS   reply to ghost (tree view)
 PASS   reply to ghost (RT)
 PASS   reply to ghost (RT/tree view)
 PASS   trusting reply-to (tree view)

T520-show: Testing "notmuch show"
 PASS   exit code for show invalid query
 PASS   warning for --mbox --decrypt
 PASS   warning for --mbox --verify
 PASS   notmuch show --sort=newest-first
 PASS   notmuch show --sort=oldest-first
 PASS   notmuch show --sort for single thread
 PASS   sexpr query: (and "wonderful" "wizard")
 PASS   sexpr query: (or "php" "wizard")
 PASS   sexpr query: wizard
 PASS   sexpr query: Wizard
 PASS   sexpr query: (attachment notmuch-help.patch)
 BROKEN quoting in From
	--- T520-show.12.expected	2025-04-16 21:47:19.727720159 +0000
	+++ T520-show.12.output	2025-04-16 21:47:19.727720159 +0000
	@@ -1 +1 @@
	-From: "<foo@example.org>," <bar@example.org>
	+From: <foo@example.org>, <bar@example.org>
 PASS   format json, --duplicate=2, duplicate key
 PASS   format json, subject, --duplicate=1
 PASS   format json, subject, --duplicate=2
 PASS   format json, body, --duplicate=1
 PASS   format json, body, --duplicate=2
 PASS   format json, --duplicate=1, 'duplicate' key
 PASS   format json, --duplicate=2, 'duplicate' key
 PASS   format json, --duplicate=3, 'duplicate' key
 PASS   format json, --duplicate=4, 'duplicate' key
 PASS   format json, --duplicate=5, 'duplicate' key

T530-upgrade: Testing database upgrades
 PASS   upgrade is triggered by missing 'multiple paths per message'
 PASS   backup can be restored ['multiple paths per message']
 PASS   upgrade is triggered by missing 'relative directory paths'
 PASS   backup can be restored ['relative directory paths']
 PASS   upgrade is triggered by missing 'exact folder:/path: search'
 PASS   backup can be restored ['exact folder:/path: search']
 PASS   upgrade is triggered by missing 'mail documents for missing messages'
 PASS   backup can be restored ['mail documents for missing messages']
 PASS   upgrade is triggered by missing 'modification tracking'
 PASS   backup can be restored ['modification tracking']
 PASS   upgrade not triggered by missing 'from/subject/message-ID in database'
 PASS   upgrade not triggered by missing 'indexed MIME types'
 PASS   upgrade not triggered by missing 'index body and headers separately'
 PASS   upgrade with configured backup dir
 PASS   upgrade with relative configured backup dir

T550-db-features: Testing database version and feature compatibility
 PASS   future database versions abort open
 PASS   unknown 'rw' feature aborts read/write open
 PASS   unknown 'rw' feature aborts read-only open
 PASS   unknown 'w' feature aborts read/write open
 PASS   unknown 'w' feature does not abort read-only open

T560-lib-error: Testing error reporting for library
 PASS   building database
 PASS   Open null pointer
 PASS   Open relative path
 PASS   Create database in relative path
 PASS   Open nonexistent database
 PASS   create NULL path
 PASS   Create database in nonexistent directory
 PASS   Write to read-only database
 PASS   Add non-existent file
 PASS   compact, overwriting existing backup
 PASS   Xapian exception finding message
 PASS   Xapian exception creating directory
 PASS   Xapian exception searching messages
 PASS   Xapian exception counting messages

T562-lib-database: Testing notmuch_database_* API
 PASS   building database
 PASS   get status_string with closed db
 PASS   get path with closed db
 PASS   get version with closed db
 PASS   re-close a closed db
 PASS   destroy a closed db
 PASS   destroy an open db
 PASS   check a closed db for upgrade
 PASS   upgrade a closed db
 PASS   begin atomic section for a closed db
 PASS   end atomic section for a closed db
 PASS   get revision for a closed db
 PASS   get directory for a closed db
 PASS   index file with a closed db
 PASS   index file (relative path)
 PASS   index file (absolute path outside mail root)
 PASS   remove message file with a closed db
 PASS   find message by filename with a closed db
 PASS   Handle getting tags from closed database
 PASS   get config from closed database
 PASS   set config in closed database
 PASS   get indexopts from closed database
 PASS   get decryption policy from closed database
 PASS   set decryption policy with closed database

T563-lib-directory: Testing notmuch_directory_* API
 PASS   building database
 PASS   get child directories for a closed db
 PASS   get child filenames for a closed db
 PASS   delete directory document for a closed db
 PASS   get/set mtime of directory for a closed db

T564-lib-query: Testing notmuch_query_* API
 PASS   building database
 PASS   roundtrip query string with closed db
 PASS   retrieve closed db from query
 PASS   set omit_excluded on closed db
 PASS   roundtrip sort on closed db
 PASS   add tag_exclude on closed db
 PASS   search threads on closed db
 PASS   search messages on closed db
 PASS   count messages on closed db
 PASS   count threads on closed db
 PASS   destroy query with closed db

T565-lib-tags: Testing API tests for tags
 PASS   building database
 PASS   Xapian exception getting tags
 PASS   NULL tags are not valid

T566-lib-message: Testing API tests for notmuch_message_*
 PASS   building database
 PASS   Handle getting message-id from closed database
 PASS   Handle getting thread-id from closed database
 PASS   Handle getting header from closed database
 PASS   Handle getting replies from closed database
 PASS   Handle getting message filename from closed database
 PASS   Handle getting all message filenames from closed database
 PASS   iterate over all message filenames from closed database
 PASS   Handle getting ghost flag from closed database
 PASS   Handle getting date from closed database
 PASS   Handle getting tags from closed database
 PASS   Handle counting files from closed database
 PASS   Handle adding tag with closed database
 PASS   Handle removing tag with closed database
 PASS   Handle read maildir flag with closed database
 PASS   Handle checking maildir flag with closed db (new API)
 PASS   Handle converting maildir flags to tags with closed db
 PASS   _notmuch_message_add_term catches exceptions
 PASS   _notmuch_message_remove_term catches exceptions
 PASS   _notmuch_message_add_filename on closed db
 PASS   _notmuch_message_remove_filename on closed db
 PASS   Handle converting tags to maildir flags with closed db
 PASS   Handle converting tags to maildir flags with corrupted db
 PASS   Handle removing all tags with closed db
 PASS   Handle freezing message with closed db
 PASS   Handle thawing message with closed db
 PASS   Handle destroying message with closed db
 PASS   Handle retrieving closed db from message
 PASS   Handle reindexing message with closed db
 PASS   remove message with corrupted db

T568-lib-thread: Testing API tests for notmuch_thread_*
 PASS   building database
 PASS   finding thread
 PASS   get thread-id from closed database
 PASS   get total messages with closed database
 PASS   get total files with closed database
 PASS   get top level messages with closed database
 PASS   iterate over level messages with closed database
 PASS   iterate over level messages with closed database
 PASS   iterate over replies with closed database
 PASS   iterate over all messages with closed database
 PASS   get authors from closed database
 PASS   get subject from closed database
 PASS   oldest date from closed database
 PASS   newest date from closed database
 PASS   iterate tags from closed database
 PASS   collect tags with closed database
 PASS   destroy thread with closed database

T570-revision-tracking: Testing database revision tracking
 PASS   notmuch_database_get_revision
 PASS   output of count matches test code
 PASS   modification count increases
 PASS   search succeeds with correct uuid
 PASS   uuid works as global option
 PASS   uuid works as global option II
 PASS   search fails with incorrect uuid
 PASS   show succeeds with correct uuid
 PASS   show fails with incorrect uuid
 PASS   tag succeeds with correct uuid
 PASS   tag fails with incorrect uuid
 PASS   lastmod:0.. matches everything
 PASS   lastmod:1000000.. matches nothing
 PASS   exclude one message using lastmod
 PASS   exclude one message using negative lastmod (sexp)
 PASS   exclude one message using negative lastmod
 PASS   exclude one message using negative lastmod (second param)
 PASS   negative lastmod (two parameters)

T580-thread-search: Testing test of searching by thread-id
 PASS   Every message is found in exactly one thread
 PASS   roundtripping message-ids via thread-ids

T585-thread-subquery: Testing test of searching by using thread subqueries
 PASS   Basic query that matches no messages
 PASS   Same query against threads
 PASS   Mix thread and non-threads query
 PASS   Compound subquery
 PASS   Syntax/quoting error in subquery

T590-libconfig: Testing library config API
 PASS   notmuch_database_{set,get}_config
 PASS   notmuch_database_get_config_list: empty list
 PASS   notmuch_database_get_config_list: closed db
 PASS   notmuch_database_get_config_list: all pairs
 PASS   notmuch_database_get_config_list: all pairs (closed db)
 PASS   notmuch_database_get_config_list: one prefix
 PASS   dump config
 PASS   restore config
 PASS   override config from file
 PASS   NOTMUCH_CONFIG_HOOK_DIR: traditional
 PASS   NOTMUCH_CONFIG_HOOK_DIR: xdg
 PASS   notmuch_config_get_values
 PASS   notmuch_config_get_values (ignore leading/trailing whitespace)
 PASS   notmuch_config_get_values_string
 PASS   notmuch_config_get_values (restart)
 PASS   notmuch_config_get_values, trailing ;
 PASS   get config by key
 PASS   set config by key
 PASS   load default values
 PASS   override config from ${NOTMUCH_CONFIG}
 PASS   override config from ${HOME}/.notmuch-config
 PASS   override config from ${XDG_CONFIG_HOME}/notmuch
 PASS   override config from ${XDG_CONFIG_HOME}/notmuch with profile
 PASS   override config from ${HOME}/.notmuch-config.work (via args)
 PASS   no config, fail to open database
 PASS   open database from NOTMUCH_DATABASE
 PASS   NOTMUCH_DATABASE overrides config
 PASS   notmuch_database_get_config (ndlc)
 PASS   notmuch_database_get_config_list: all pairs (ndlc)
 PASS   notmuch_database_get_config_list: one prefix (ndlc)
 PASS   list by keys (ndlc)
 PASS   load default values (ndlc, nonexistent config)
 PASS   override config from ${HOME}/.notmuch-config (ndlc)
 PASS   notmuch_config_get_pairs: prefix (ndlc)
 PASS   notmuch_config_get_pairs: all pairs (ndlc)
 PASS   open: database set to null on missing config
 PASS   open: database set to null on missing config (env)
 PASS   create: database set to null on missing config
 PASS   create: database set to null on missing config (env)
 PASS   load_config: database set non-null on missing config
 PASS   load_config: database non-null on missing config (env)
 PASS   load_config: database set to NULL on fatal error
 PASS   open: database parameter overrides implicit config
 PASS   open/error: config=empty with no mail root in db 
 PASS   open/error: config=empty with no mail root in db (xdg)

T592-thread-breakage: Testing thread breakage during reindexing
 PASS   There should be no threads initially
 PASS   There should be no ghosts initially
 PASS   One message in: one thread
 PASS   looking for 1 instance of 'apple'
 PASS   looking for 0 instance of 'banana'
 PASS   Expecting 0 ghosts(s)
 PASS   Second message in the same thread: one thread
 PASS   looking for 1 instance of 'apple'
 PASS   looking for 1 instance of 'banana'
 PASS   Expecting 0 ghosts(s)
 PASS   First message removed: still only one thread
 PASS   looking for 0 instance of 'apple'
 PASS   looking for 1 instance of 'banana'
 PASS   should be one ghost after first message removed
 PASS   First message reappears: should return to the same thread
 PASS   looking for 1 instance of 'apple'
 PASS   looking for 1 instance of 'banana'
 PASS   Expecting 0 ghosts(s)
 PASS   Removing second message: still only one thread
 PASS   looking for 1 instance of 'apple'
 PASS   looking for 0 instance of 'banana'
 BROKEN No ghosts should remain after deletion of second message
	--- T592-thread-breakage.22.expected	2025-04-16 21:47:32.953881696 +0000
	+++ T592-thread-breakage.22.output	2025-04-16 21:47:32.953881696 +0000
	@@ -1 +1 @@
	-0
	+1
 PASS   All messages gone: no threads
 PASS   looking for 0 instance of 'apple'
 PASS   looking for 0 instance of 'banana'
 PASS   No ghosts should remain after full thread deletion

T595-reopen: Testing library reopen API
 PASS   notmuch_database_reopen (read=>write)
 PASS   notmuch_database_reopen (read=>read)
 PASS   notmuch_database_reopen (write=>read)
 PASS   notmuch_database_reopen (write=>write)

T600-named-queries: Testing named queries
 PASS   error adding named query to DB before initialization
 PASS   adding named query (database)
 PASS   adding nested named query
 PASS   retrieve named query
 PASS   List all queries
 PASS   dump named queries
 PASS   dumping large queries
 PASS   delete named queries
 PASS   restore named queries
 PASS   search named query
 PASS   search named query with other terms
 PASS   search nested named query

T610-message-property: Testing message property API
 PASS   notmuch_message_{add,get,remove}_property
 PASS   testing string map binary search (via message properties)
 PASS   notmuch_message_get_properties: empty list
 PASS   notmuch_message_properties: one value
 PASS   notmuch_message_remove_all_properties
 PASS   notmuch_message_properties: multiple values
 PASS   notmuch_message_properties: prefix
 PASS   notmuch_message_properties: modify during iteration
 PASS   dump message properties
 PASS   dump _only_ message properties
 PASS   restore missing message property (single line)
 PASS   restore missing message property (full dump)
 PASS   restore clear extra message property
 PASS   test 'property:' queries: empty
 PASS   test 'property:' queries: single message
 FAIL   msg.properties (python)
	--- T610-message-property.16.EXPECTED	2025-04-16 21:47:34.559319937 +0000
	+++ T610-message-property.16.OUTPUT	2025-04-16 21:47:34.559319937 +0000
	@@ -1,3 +0,0 @@
	-testkey1 = alice
	-testkey1 = bob
	-testkey1 = testvalue2
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ModuleNotFoundError: No module named 'notmuch2'
 FAIL   msg.properties (python, prefix)
	--- T610-message-property.17.EXPECTED	2025-04-16 21:47:34.570833114 +0000
	+++ T610-message-property.17.OUTPUT	2025-04-16 21:47:34.570833114 +0000
	@@ -1,6 +0,0 @@
	-testkey1 = alice
	-testkey1 = bob
	-testkey1 = testvalue2
	-testkey3 = alice3
	-testkey3 = bob3
	-testkey3 = testvalue3
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ModuleNotFoundError: No module named 'notmuch2'
 PASS   msg.properties (python, exact)
 PASS   notmuch_message_remove_all_properties_with_prefix
 PASS   edit property on removed message without uncaught exception
 PASS   remove all properties on removed message without uncaught exception

T620-lock: Testing locking
 PASS   blocking open

T630-emacs-draft: Testing Emacs Draft Handling
 PASS   Saving a draft indexes it
 PASS   Saving a draft tags previous draft as deleted
 PASS   Saving a signed draft adds header
 PASS   Refusing to save an encrypted draft
 PASS   Resuming a signed draft
 PASS   Saving a draft keeps hidden headers

T640-database-modified: Testing DatabaseModifiedError handling
 PASS   catching DatabaseModifiedError in _notmuch_message_ensure_metadata

T650-regexp-query: Testing regular expression searches
 PASS   empty path:// search
 PASS   empty folder:// search
 PASS   unanchored folder:// specification
 PASS   anchored folder:// search
 PASS   unanchored path:// specification
 PASS   anchored path:// search
 PASS   null from: search
 PASS   null subject: search
 PASS   bracketed subject search (with dquotes)
 PASS   bracketed subject search (with dquotes and operator 'or')
 PASS   bracketed subject search (with dquotes and operator 'and')
 PASS   bracketed subject search (with phrase, operator 'or')
 PASS   bracketed subject search (with phrase, operator 'and')
 PASS   xapian wildcard search for from:
 PASS   xapian wildcard search for subject:
 PASS   quoted xapian keyword search for from:
 PASS   quoted xapian keyword search for subject:
 PASS   regexp from search, case sensitive
 PASS   empty regexp or query
 PASS   non-empty regexp and query
 PASS   regexp from search, duplicate term search
 PASS   long enough regexp matches only desired senders
 PASS   shorter regexp matches one more sender
 PASS   regexp subject search, non-ASCII
 PASS   regexp subject search, punctuation
 PASS   regexp subject search, no punctuation
 PASS   combine regexp from and subject
 PASS   regexp error reporting
 PASS   empty mid search
 PASS   non-empty mid regex search
 PASS   combine regexp mid and subject
 PASS   unanchored tag search
 PASS   anchored tag search

T660-bad-date: Testing parsing of bad dates
 PASS   Bad dates translate to a date after the Unix epoch

T670-duplicate-mid: Testing duplicate message ids
 PASS   at most 1 thread-id per xapian document
 PASS   search: first indexed subject preserved
 BROKEN First subject preserved in notmuch-show (json)
	--- T670-duplicate-mid.3.expected	2025-04-16 21:47:44.012016770 +0000
	+++ T670-duplicate-mid.3.output	2025-04-16 21:47:44.012016770 +0000
	@@ -2,6 +2,7 @@
	     [
	         [
	             {
	+                "crypto": {},
	                 "date_relative": "2001-01-05",
	                 "excluded": false,
	                 "filename": [
	@@ -12,7 +13,7 @@
	                 "headers": {
	                     "Date": "GENERATED_DATE",
	                     "From": "Notmuch Test Suite <test_suite@notmuchmail.org>",
	-                    "Subject": "message 1",
	+                    "Subject": "message 0",
	                     "To": "Notmuch Test Suite <test_suite@notmuchmail.org>"
	                 },
	                 "id": "XXXXX",
 PASS   Search for second subject
 BROKEN Regexp search for second subject
	--- T670-duplicate-mid.5.EXPECTED	2025-04-16 21:47:44.022102942 +0000
	+++ T670-duplicate-mid.5.OUTPUT	2025-04-16 21:47:44.022102942 +0000
	@@ -1,3 +0,0 @@
	-MAIL_DIR/copy0
	-MAIL_DIR/copy1
	-MAIL_DIR/copy2
 PASS   search for body in duplicate file
 PASS   reindex drops terms in duplicate file
 PASS   reindex choses subject from first filename
 PASS   Deleted first duplicate file does not stop notmuch show from working

T680-html-indexing: Testing indexing of html parts
 PASS   embedded images should not be indexed
 PASS   ignore > in attribute text
 PASS   non tag text should be indexed

T690-command-line-args: Testing command line arguments
 PASS   bad option to show
 PASS   string option with space
 PASS   string option with =
 PASS   string option with :
 PASS   single keyword option with space
 PASS   single keyword option with =
 PASS   single keyword option with :
 PASS   multiple keyword options with space
 PASS   multiple keyword options with =
 PASS   mixed space and = delimiters
 PASS   mixed space and : delimiters
 PASS   show --entire-thread
 PASS   show --exclude

T700-reindex: Testing reindexing messages
 PASS   reindex all messages: ()
 PASS   reindex all messages: (not)
 PASS   reindex all messages: (and)
 PASS   reindex all messages: (or ())
 PASS   reindex all messages: (or (not))
 PASS   reindex all messages: (or (and))
 PASS   reindex all messages: (or (and) (or) (not (and)))
 PASS   reindex preserves threads
 PASS   reindex after removing duplicate file preserves threads
 PASS   reindex preserves message-ids
 PASS   reindex preserves tags
 PASS   reindex preserves tags with special prefixes
 PASS   reindex moves a message between threads
 PASS   reindex detects removal of all files
 PASS   reindex detects removal of all files
 PASS   reindex preserves properties
 PASS   reindex of lkml corpus preserves threads
 PASS   reindex after removing corpus

T710-message-id: Testing message id parsing
 PASS   good message ids
 PASS   leading and trailing space is OK
 PASS   <> delimiters are required
 PASS   embedded whitespace is forbidden
 PASS   folded real life bad In-Reply-To values

T720-emacs-attachment-warnings: Testing emacs attachment warnings
 PASS   notmuch-test-attachment-warning part 1

T720-lib-lifetime: Testing Lifetime constraints for library
 PASS   building database
 PASS   Message outlives parent Messages from replies

T730-emacs-forwarding: Testing emacs forwarding
 PASS   Forward setting the correct references header
 PASS   Forwarding adding the forwarded tag

T740-body: Testing search body
 PASS   search with body: prefix
 PASS   search without body: prefix
 PASS   negated body: prefix
 PASS   search unprefixed for prefixed term
 PASS   search with body: prefix for term only in subject

T750-gzip: Testing support for gzipped messages
 PASS   Single new gzipped message
 PASS   Single new gzipped message (full-scan)
 PASS   Multiple new messages, one gzipped
 PASS   Multiple new messages, one gzipped (full-scan)
 PASS   Renamed (gzipped) message
 PASS   notmuch search with partially gzipped mail store
 PASS   notmuch search --output=files with partially gzipped mail store
 PASS   show un-gzipped message
 PASS   show un-gzipped message (format mbox)
 PASS   show un-gzipped message (format raw)
 PASS   show gzipped message
 PASS   show gzipped message (mbox)
 PASS   show gzipped message (raw)
 PASS   new doesn't run out of file descriptors with many gzipped files

T750-user-header: Testing indexing user specified headers
 PASS   adding illegal prefix name, bad utf8
 PASS   adding illegal prefix name, reserved for notmuch
 PASS   adding illegal prefix name, non-word character.
 PASS   adding empty prefix name.
 PASS   adding user header
 PASS   adding existing user header
 PASS   retrieve user header
 PASS   reindex after adding header preserves threads
 PASS   List all user headers
 PASS   parse user prefix
 PASS   parse user prefix, stemmed
 PASS   parse user prefix, phrase
 PASS   index user header
 PASS   index user header, config from file

T760-as-text: Testing index attachments as text
 PASS   empty as_text; skip text/x-diff
 PASS   as_index is text/; find text/x-diff
 PASS   reindex with empty as_text, skips text/x-diff
 PASS   reindex with empty as_text; skips application/pdf
 PASS   reindex with as_text as text/; finds text/x-diff
 PASS   reindex with as_text as text/; skips application/pdf
 PASS   as_text has multiple regexes
 PASS   as_text is non-anchored regex
 PASS   as_text is 'application/pdf'
 PASS   as_text is bad regex

T770-emacs-subject-warnings: Testing emacs subject warnings
 PASS   notmuch-test-subject-warning part 1

T800-asan: Testing run code with ASAN enabled against the library
 PASS   open and destroy

T810-tsan: Testing run code with TSan enabled against the library
 PASS   create
 PASS   query
 PASS   sexp query

T850-git: Testing "notmuch git" to save and restore tags
 PASS   init
 PASS   init (git.path)
 PASS   clone
 PASS   initial commit needs force
 PASS   committing new prefix requires force
 PASS   committing new prefix works with force
 PASS   checkout new prefix requires force
 PASS   checkout new prefix works with force
 PASS   commit
 PASS   commit --force succeeds
 PASS   changing git.safe_fraction succeeds
 PASS   commit, with quoted tag
 PASS   commit (incremental)
 PASS   commit (change prefix)
 PASS   large checkout needs --force
 PASS   checkout (git.safe_fraction)
 PASS   checkout
 PASS   archive
 PASS   status
 PASS   status (global config argument)
 PASS   fetch
 PASS   merge
 PASS   push
 PASS   reset
 PASS   reset (require force for large change)
 PASS   reset (don't require force for large change to one message)
 PASS   reset --force
 PASS   environment passed through when run as 'notmuch git'
 PASS   --nmbug argument sets defaults
 PASS   invoke as nmbug sets defaults
 PASS   env variable NOTMUCH_GIT_DIR works when invoked as nmbug
 PASS   env variable NOTMUCH_GIT_DIR works when invoked as 'notmuch git'
 PASS   env variable NOTMUCH_GIT_DIR overrides config when invoked as 'nmbug'
 PASS   env variable NOTMUCH_GIT_DIR overrides config when invoked as 'notmuch git'
 PASS   env variable NOTMUCH_GIT_PREFIX works when invoked as 'nmbug'
 PASS   env variable NOTMUCH_GIT_PREFIX works when invoked as nmbug
 PASS   env variable NOTMUCH_GIT_PREFIX overrides config when invoked as 'nmbug'
 PASS   env variable NOTMUCH_GIT_PREFIX overrides config when invoked as 'notmuch git'
 PASS   init, xdg default location
 PASS   init, xdg default location, with profile
 PASS   init, configured location
 PASS   configured tag prefix
 PASS   default version is 1
 PASS   illegal version
 PASS   init version=0
 PASS   initial commit version=0
 PASS   second commit repo=0
 PASS   checkout repo=0 
 PASS   init version=1
 PASS   initial commit version=1
 PASS   second commit repo=1
 PASS   checkout repo=1 

Notmuch test suite complete.
1857/1868 tests passed.
9 broken tests failed as expected.
2 tests failed.
All tests in 2 files skipped.
ERROR: some tests failed; first failed returned error code 1
make: *** [test/Makefile.local:75: test] Error 1
```
