From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fido2-manage: 0-unstable-2025-06-06 -> 0-unstable-2026-05-22
Date: Thu, 12 Feb 2026 09:11:39 +0000
Message-ID: <424964.c3889660701@nixpkgs.nixlore.dev>
In-Reply-To: <424964@nixpkgs.nixlore.dev>
References: <424964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424964#issuecomment-3889660701
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424964`
Commit: `55077b0a0dc3d7ebce499e9b6b63f2723476384f`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fido2-manage

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fido2-manage

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- fido2-manage

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- fido2-manage

---

Error logs: `x86_64-darwin`

fido2-manage
<pre>-- Installing: /nix/store/kn7f363lwmmi8zr1kcij4dcz8alcsh90-fido2-manage-0-unstable-2026-02-10/share/man/man3/fido_dev_set_timeout.3.gz
-- Installing: /nix/store/kn7f363lwmmi8zr1kcij4dcz8alcsh90-fido2-manage-0-unstable-2026-02-10/share/man/man3/fido_dev_set_transport_functions.3.gz
-- Installing: /nix/store/kn7f363lwmmi8zr1kcij4dcz8alcsh90-fido2-manage-0-unstable-2026-02-10/share/man/man3/fido_dev_largeblob_set.3.gz
-- Installing: /nix/store/kn7f363lwmmi8zr1kcij4dcz8alcsh90-fido2-manage-0-unstable-2026-02-10/share/man/man3/fido_dev_largeblob_remove.3.gz
-- Installing: /nix/store/kn7f363lwmmi8zr1kcij4dcz8alcsh90-fido2-manage-0-unstable-2026-02-10/share/man/man3/fido_dev_largeblob_get_array.3.gz
-- Installing: /nix/store/kn7f363lwmmi8zr1kcij4dcz8alcsh90-fido2-manage-0-unstable-2026-02-10/share/man/man3/fido_dev_largeblob_set_array.3.gz
-- Installing: /nix/store/kn7f363lwmmi8zr1kcij4dcz8alcsh90-fido2-manage-0-unstable-2026-02-10/share/man/man3/fido_set_log_handler.3.gz
-- Installing: /nix/store/kn7f363lwmmi8zr1kcij4dcz8alcsh90-fido2-manage-0-unstable-2026-02-10/share/man/man3/rs256_pk_free.3.gz
-- Installing: /nix/store/kn7f363lwmmi8zr1kcij4dcz8alcsh90-fido2-manage-0-unstable-2026-02-10/share/man/man3/rs256_pk_from_ptr.3.gz
-- Installing: /nix/store/kn7f363lwmmi8zr1kcij4dcz8alcsh90-fido2-manage-0-unstable-2026-02-10/share/man/man3/rs256_pk_from_EVP_PKEY.3.gz
-- Installing: /nix/store/kn7f363lwmmi8zr1kcij4dcz8alcsh90-fido2-manage-0-unstable-2026-02-10/share/man/man3/rs256_pk_from_RSA.3.gz
-- Installing: /nix/store/kn7f363lwmmi8zr1kcij4dcz8alcsh90-fido2-manage-0-unstable-2026-02-10/share/man/man3/rs256_pk_to_EVP_PKEY.3.gz
Running phase: fixupPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;fixupPhase&quot;}
checking for references to /nix/var/nix/builds/nix-99878-2573167308/ in /nix/store/kn7f363lwmmi8zr1kcij4dcz8alcsh90-fido2-manage-0-unstable-2026-02-10...
gzipping man pages under /nix/store/kn7f363lwmmi8zr1kcij4dcz8alcsh90-fido2-manage-0-unstable-2026-02-10/share/man/
patching script interpreter paths in /nix/store/kn7f363lwmmi8zr1kcij4dcz8alcsh90-fido2-manage-0-unstable-2026-02-10
/nix/store/kn7f363lwmmi8zr1kcij4dcz8alcsh90-fido2-manage-0-unstable-2026-02-10/bin/fido2-manage: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/bash&quot;
stripping (with command strip and flags -S) in  /nix/store/kn7f363lwmmi8zr1kcij4dcz8alcsh90-fido2-manage-0-unstable-2026-02-10/lib /nix/store/kn7f363lwmmi8zr1kcij4dcz8alcsh90-fido2-manage-0-unstable-2026-02-10/bin
substituteStream() in derivation fido2-manage-0-unstable-2026-02-10: ERROR: pattern /usr/local/bin/ doesn&#x27;t match anything in file &#x27;/nix/store/kn7f363lwmmi8zr1kcij4dcz8alcsh90-fido2-manage-0-unstable-2026-02-10/bin/fido2-manage&#x27;</pre>

---

Error logs: `aarch64-darwin`

fido2-manage
<pre>-- Installing: /nix/store/iiipqnblfg62is6c6m2rag04frhacw28-fido2-manage-0-unstable-2026-02-10/share/man/man3/fido_dev_set_timeout.3.gz
-- Installing: /nix/store/iiipqnblfg62is6c6m2rag04frhacw28-fido2-manage-0-unstable-2026-02-10/share/man/man3/fido_dev_set_transport_functions.3.gz
-- Installing: /nix/store/iiipqnblfg62is6c6m2rag04frhacw28-fido2-manage-0-unstable-2026-02-10/share/man/man3/fido_dev_largeblob_set.3.gz
-- Installing: /nix/store/iiipqnblfg62is6c6m2rag04frhacw28-fido2-manage-0-unstable-2026-02-10/share/man/man3/fido_dev_largeblob_remove.3.gz
-- Installing: /nix/store/iiipqnblfg62is6c6m2rag04frhacw28-fido2-manage-0-unstable-2026-02-10/share/man/man3/fido_dev_largeblob_get_array.3.gz
-- Installing: /nix/store/iiipqnblfg62is6c6m2rag04frhacw28-fido2-manage-0-unstable-2026-02-10/share/man/man3/fido_dev_largeblob_set_array.3.gz
-- Installing: /nix/store/iiipqnblfg62is6c6m2rag04frhacw28-fido2-manage-0-unstable-2026-02-10/share/man/man3/fido_set_log_handler.3.gz
-- Installing: /nix/store/iiipqnblfg62is6c6m2rag04frhacw28-fido2-manage-0-unstable-2026-02-10/share/man/man3/rs256_pk_free.3.gz
-- Installing: /nix/store/iiipqnblfg62is6c6m2rag04frhacw28-fido2-manage-0-unstable-2026-02-10/share/man/man3/rs256_pk_from_ptr.3.gz
-- Installing: /nix/store/iiipqnblfg62is6c6m2rag04frhacw28-fido2-manage-0-unstable-2026-02-10/share/man/man3/rs256_pk_from_EVP_PKEY.3.gz
-- Installing: /nix/store/iiipqnblfg62is6c6m2rag04frhacw28-fido2-manage-0-unstable-2026-02-10/share/man/man3/rs256_pk_from_RSA.3.gz
-- Installing: /nix/store/iiipqnblfg62is6c6m2rag04frhacw28-fido2-manage-0-unstable-2026-02-10/share/man/man3/rs256_pk_to_EVP_PKEY.3.gz
Running phase: fixupPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;fixupPhase&quot;}
checking for references to /nix/var/nix/builds/nix-99890-257518720/ in /nix/store/iiipqnblfg62is6c6m2rag04frhacw28-fido2-manage-0-unstable-2026-02-10...
gzipping man pages under /nix/store/iiipqnblfg62is6c6m2rag04frhacw28-fido2-manage-0-unstable-2026-02-10/share/man/
patching script interpreter paths in /nix/store/iiipqnblfg62is6c6m2rag04frhacw28-fido2-manage-0-unstable-2026-02-10
/nix/store/iiipqnblfg62is6c6m2rag04frhacw28-fido2-manage-0-unstable-2026-02-10/bin/fido2-manage: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/bash&quot;
stripping (with command strip and flags -S) in  /nix/store/iiipqnblfg62is6c6m2rag04frhacw28-fido2-manage-0-unstable-2026-02-10/lib /nix/store/iiipqnblfg62is6c6m2rag04frhacw28-fido2-manage-0-unstable-2026-02-10/bin
substituteStream() in derivation fido2-manage-0-unstable-2026-02-10: ERROR: pattern /usr/local/bin/ doesn&#x27;t match anything in file &#x27;/nix/store/iiipqnblfg62is6c6m2rag04frhacw28-fido2-manage-0-unstable-2026-02-10/bin/fido2-manage&#x27;</pre>
