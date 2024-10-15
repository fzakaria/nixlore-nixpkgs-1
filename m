From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.opentelemetry-proto: fix `protobuf` version
Date: Tue, 15 Oct 2024 11:55:49 +0000
Message-ID: <348738.c2413709711@nixpkgs.nixlore.dev>
In-Reply-To: <348738@nixpkgs.nixlore.dev>
References: <348738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348738#issuecomment-2413709711
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch cannot be applied:

```
python3.12-opentelemetry-proto> --------------------------
python3.12-opentelemetry-proto> File to patch:
python3.12-opentelemetry-proto> Skip this patch? [y]
python3.12-opentelemetry-proto> Skipping patch.
python3.12-opentelemetry-proto> 14 out of 14 hunks ignored
error: builder for '/nix/store/2l4zppnx974sf45b4qr357rczf3d3dch-python3.12-opentelemetry-proto-1.26.0.drv' failed with exit code 1;
       last 50 log lines:
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 1 out of 1 hunk ignored
       > can't find file to patch at input line 7661
       > Perhaps you used the wrong -p or --strip option?
       > The text leading up to this was:
       > --------------------------
       > |diff --git a/opentelemetry-proto/src/opentelemetry/proto/trace/v1/trace_pb2.py b/opentelemetry-proto/src/opentelemetry/proto/trace/v1/trace_pb2.py
       > |index 5a9fec5eaa3..f573faa6ff3 100644
       > |--- a/opentelemetry-proto/src/opentelemetry/proto/trace/v1/trace_pb2.py
       > |+++ b/opentelemetry-proto/src/opentelemetry/proto/trace/v1/trace_pb2.py
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 1 out of 1 hunk ignored
       > can't find file to patch at input line 7825
       > Perhaps you used the wrong -p or --strip option?
       > The text leading up to this was:
       > --------------------------
       > |diff --git a/opentelemetry-proto/src/opentelemetry/proto/trace/v1/trace_pb2.pyi b/opentelemetry-proto/src/opentelemetry/proto/trace/v1/trace_pb2.pyi
       > |index b1aaf784c9c..d75e7e03181 100644
       > |--- a/opentelemetry-proto/src/opentelemetry/proto/trace/v1/trace_pb2.pyi
       > |+++ b/opentelemetry-proto/src/opentelemetry/proto/trace/v1/trace_pb2.pyi
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 12 out of 12 hunks ignored
       > The next patch would delete the file opentelemetry-proto/test-requirements-1.txt,
       > which does not exist!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored
       > Cannot rename file without two valid file names
       > 1 out of 1 hunk ignored
       > can't find file to patch at input line 8776
       > Perhaps you used the wrong -p or --strip option?
       > The text leading up to this was:
       > --------------------------
       > |diff --git a/tox.ini b/tox.ini
       > |index 973158af1f1..69d9a08b472 100644
       > |--- a/tox.ini
       > |+++ b/tox.ini
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 14 out of 14 hunks ignored
       For full logs, run 'nix log /nix/store/2l4zppnx974sf45b4qr357rczf3d3dch-python3.12-opentelemetry-proto-1.26.0.drv'.
~/C/N/nixpkgs > HEAD > cd72fbd +8  [!] ((no description set) rsslrl a2e30 (empty)) ✘
```
