From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuberite: init at 0-unstable-2024-09-08
Date: Sun, 08 Dec 2024 12:38:39 +0000
Message-ID: <343336.c2525758118@nixpkgs.nixlore.dev>
In-Reply-To: <343336@nixpkgs.nixlore.dev>
References: <343336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343336#issuecomment-2525758118
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg complains about failed tests
```
Test started: BlockTypePalette
Testing the basic BlockTypePalette's APIs...
Testing the createTransformMapAddMissing API...
Testing the createTransformMapWithFallback API...
Testing palette load error reporting.
Testing loading a simple JSON palette
Testing loading a complex JSON palette
Testing loading a simple regular TSV palette
Testing loading a simple upgrade TSV palette
Testing loading a palette from file "base.btp.txt" (1.13)
Stopwatch: Loading palette took 0.000 sec
Test has failed, an exception was thrown: * Line 1, Column 1
  Syntax error: value, object or array expected.
```
