From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.apache-beam: 2.59.0 -> 2.60.0
Date: Fri, 21 Jun 2024 13:53:21 +0000
Message-ID: <299034.c2182800882@nixpkgs.nixlore.dev>
In-Reply-To: <299034@nixpkgs.nixlore.dev>
References: <299034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299034#issuecomment-2182800882
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it already building? Would be nice to unbreak the module again :)

Not really: the tests phase during collection:
```
=========================== short test summary info ============================
ERROR apache_beam/options/pipeline_options_validator_test.py - TypeError: cannot pickle 'EncodedFile' object
ERROR apache_beam/yaml/examples/testing/examples_test.py - FileNotFoundError: [Errno 2] No such file or directory: '/build/source/sdks...
ERROR apache_beam/yaml/programming_guide_test.py - FileNotFoundError: [Errno 2] No such file or directory: '/build/source/sdks...
ERROR apache_beam/yaml/readme_test.py - FileNotFoundError: [Errno 2] No such file or directory: '/build/source/sdks...
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
=========== 29 skipped, 23 deselected, 7 warnings, 4 errors in 5.75s ===========
```
